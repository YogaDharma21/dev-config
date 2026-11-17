---
name: yolo
description: "Autonomous end-to-end execution from initial prompt to PR with zero questions, automatic recommendation selection, and bounded review loops."
---

# YOLO (Autonomous End-to-End Pipeline)

Execute tasks end-to-end from user prompt to published pull request without pausing for confirmation or asking interactive questions. Always enforce humanize style: minimal words, zero fluff, zero emojis, zero em dashes.

## Core Rules

1. **Zero questions:** Never invoke interactive question tools or prompt the user for clarification. Inspect the codebase directly and automatically select the top recommended architecture and technical decisions.
2. **Unattended spec handoff:** Draft the lean technical specification and vertical slice DAG in a subagent, then immediately hand off to build without a confirmation pause.
3. **Sequential build:** Implement vertical slices sequentially via child subagents with atomic commits and quiet main thread reporting.
4. **Autonomous review:** Inspect changes via review subagent. Automatically dispatch fix subagents for any blocker findings up to a hard cap of 4 iterations.
5. **Autonomous launch:** Run pre-flight checks, push semantic branch to remote, publish PR via `.pr_description.md` (UTF-8), and output only the final PR link.
6. **Strict halt criteria:** Halt execution and prompt the user only under fatal conditions:
   - Review loop hard cap of 4 iterations exceeded with unresolved blocker findings.
   - Remote git push failure (for example, authentication or network failure).
   - Fatal test environment or harness failure preventing execution.

## Execution Pipeline

### Step 1: Autonomous Discovery & Decisions
- Inspect workspace context, existing file structures, interfaces, and git history.
- Resolve requirements, constraints, and architecture trade-offs autonomously.
- Select the top recommended pattern matching existing repository conventions.

### Step 2: Unattended Spec & Slice Generation
- Dispatch subagent to produce:
  1. Lean Technical Specification: problem statement, solution, module seams, verification seams, and out of scope.
  2. Vertical Slice DAG: ordered tracer bullets with explicit dependencies.
- Log spec summary quietly to main thread.
- Transition immediately to build without user confirmation.

### Step 3: Sequential Slice Build
- Work the DAG frontier sequentially, implementing one slice at a time.
- For each slice, dispatch a child subagent:
  - Enforce humanize style.
  - Apply minimal implementation and test-first verification at seams.
  - Create atomic commit: `git commit -m "<type>(<scope>): <description>"`.
  - Maintain process safety: kill only specific hung PIDs, never use blanket process kills.
- Main thread logs concise summary per slice:
  `Slice complete: <Slice Name> (<Commit SHA>)`
  `Modified: <files>` | `Verification: <status>`

### Step 4: Autonomous Review & Fix Loop
- Dispatch review subagent to inspect test suite verification, code quality, performance, and security across `git diff origin/main...HEAD`.
- Enforce Portability Test: strip tautological or generic comments.
- Loop guard (hard cap: 4 iterations) & Debug Spiral Guard:
  - If 3 consecutive iterations fail on the identical failure seam, halt immediately, isolate the flawed assumption, and report to the user.
  - If blocker findings exist, iteration count < 4, and not in a debug spiral:
    - Dispatch general subagent to apply targeted surgical fix, run verification tests, and make atomic fix commit.
    - Increment iteration count and re-run review subagent.
  - If blocker findings remain after 4 iterations:
    - Halt and report remaining blockers in main thread.
- When 0 blocker findings remain:
  - Log `Review passed: 0 blockers`.
  - Transition immediately to launch.

### Step 5: Autonomous Launch
- Dispatch launch subagent to:
  - Confirm clean working tree (`git status`).
  - Verify semantic branch naming (`feat/*`, `fix/*`, `chore/*`, `refactor/*`, `test/*`, `docs/*`).
  - Run full test and lint suites.
  - Push branch to remote: `git push -u origin HEAD`. If push fails, halt.
  - Generate PR description in `.pr_description.md` (UTF-8) with zero emojis and zero em dashes.
  - Create or update PR with GitHub CLI (`gh pr create` or `gh pr edit`).
  - Clean up `.pr_description.md`.
  - Return PR URL.
- Main thread logs single line:
  `PR launched: <PR URL>`
