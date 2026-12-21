---
name: yolo
description: "Autonomous end-to-end execution from initial prompt to PR with zero questions, automatic recommendation selection, and bounded review loops."
---

# YOLO: Autonomous End-to-End Pipeline

Execute Code tasks end-to-end from user prompt to published pull request without pausing for confirmation or asking interactive questions. Always enforce full `humanize` rules: zero parentheses in prose, zero emojis, zero em/en dashes, zero ASCII diagrams, minimal words, zero fluff. Resolve subagents, HTML rendering, and PR operations using the active host's native tools first.

## Core Rules

1. **Zero questions:** Never invoke interactive question tools or prompt the user for clarification. Inspect the codebase directly and automatically select the top recommended architecture and technical decisions.
2. **Unattended spec handoff:** Draft the lean technical specification and vertical slice DAG in a subagent, then immediately hand off to build without a confirmation pause.
3. **Fast-by-default sequential build:** Implement right-sized vertical slices sequentially via child subagents with targeted slice verification, bounded command waits, atomic commits, and quiet main thread reporting.
4. **Autonomous risk-scoped review:** Inspect changes via review subagent using risk-scoped tests and lint, expanding to full suite only on high-risk seams. Automatically dispatch fix subagents for any blocker findings up to a hard cap of 4 iterations.
5. **Autonomous launch:** Run light pre-flight checks, skipping re-runs when `HEAD` matches the `review` verified SHA; push semantic branch to remote; publish PR via host PR tools or UTF-8 `.pr_description.md` + `gh`; and output only the final PR link, plus an interactive HTML visual or screenshot if visual UI changed. Never draw ASCII boxes.
6. **Strict halt criteria:** Halt execution and prompt the user only under fatal conditions:
   - Review loop hard cap of 4 iterations exceeded with unresolved blocker findings.
   - A build/test command repeatedly stalls past 5-10 min even after killing the hung PID and narrowing scope.
   - Remote git push failure such as authentication or network failure.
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

### Step 3: Slice Build Waves
- Work the DAG frontier, implementing one slice at a time or disjoint unblocked slices touching separate files in one parallel wave.
- For each slice, dispatch a child subagent:
  - Enforce full `humanize` rules: zero parentheses in prose, zero emojis, zero em/en dashes.
  - Apply minimal implementation and fast targeted verification scoped to touched files/modules, avoiding `--rerun-tasks`, `--no-daemon`, or full-repo suites per slice unless speed risks regressions.
  - Observe fresh passing test output after the final edit before committing.
  - Create atomic commit: `git commit -m "<type>(<scope>): <description>"`.
  - Maintain process and hang safety: bound commands with a 5-10 min stall guard, kill only specific hung PIDs, never use blanket process kills.
- Main thread logs concise summary per slice:
  `Slice complete: <Slice Name> - <Commit SHA>`
  `Modified: <files>` | `Verification: <status>`

### Step 4: Autonomous Review & Fix Loop
- Dispatch review subagent for Stage 1 spec alignment then Stage 2 risk-scoped tests/lint, code quality, performance, and security across `git diff origin/main...HEAD`. Broaden to full suite only when touching high-risk seams such as shared state, navigation, DB/migrations, concurrency, security, or public APIs.
- Enforce Portability Test: strip tautological or generic comments.
- Loop guard capped at 4 iterations & Debug Spiral Guard:
  - If 3 consecutive iterations fail on the identical failure seam, halt immediately, isolate the flawed assumption, and report to the user.
  - If blocker findings exist, iteration count < 4, and not in a debug spiral:
    - Dispatch a child subagent via the host's delegation tool to apply targeted surgical fix, run targeted verification tests, and make atomic fix commit.
    - Increment iteration count and re-run review subagent.
  - If blocker findings remain after 4 iterations:
    - Halt and report remaining blockers in main thread.
- When 0 blocker findings remain:
  - Log `Review passed: 0 blockers, verified at <SHA>`.
  - Transition immediately to launch.

### Step 5: Autonomous Launch
- Dispatch launch subagent to:
  - Confirm clean working tree via `git status`.
  - Verify semantic branch naming: `feat/*`, `fix/*`, `chore/*`, `refactor/*`, `test/*`, or `docs/*`.
  - Skip full test/lint re-run if `HEAD` matches the `review` verified SHA; otherwise run targeted verification.
  - Push branch to remote: `git push -u origin HEAD`. If push fails, halt.
  - Generate UTF-8 PR description in `.pr_description.md` enforcing `humanize`: zero parentheses in prose, zero emojis, zero em/en dashes.
  - Create or update PR with GitHub CLI via `gh pr create` or `gh pr edit`.
  - Clean up `.pr_description.md`.
  - Return PR URL.
- Main thread logs single line:
  `PR launched: <PR URL>`
