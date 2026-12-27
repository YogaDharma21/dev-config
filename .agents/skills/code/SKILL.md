---
name: code
description: "Software engineering workflows: Quick Flow, DAG slice build, 2-stage review, PR launch, 4-phase root-cause debug, live QA, and editorial HTML repo or PR maps."
---

# Code

Six software engineering workflows sharing one execution contract. Route entry decisions through `orchestrate` when intent or scope is ambiguous.

## Shared Execution Invariants

- **Subagent isolation:** Run each workflow in a child subagent via the host-native delegation tool such as `invoke_subagent`, `delegate_task`, `spawn_agent`, or `Agent`; run directly only if the host lacks subagents. Keep the main thread free of raw diffs, build logs, and test traces.
- **Humanize Ops Mode:** Enforce `humanize` in every subagent brief, commit message, PR note, code comment, and summary: minimal words, zero fluff, zero emojis, zero em or en dashes, zero ASCII diagrams, zero parentheses in prose.
- **Hard source preservation:** Edit existing code, configs, tests, and repo docs surgically inside the requested seam. Preserve architecture, naming, public contracts, comments, and unrelated files. Never run drive-by refactors, dependency swaps, or destructive deletes or resets without explicit request and a pause confirmation.
- **Process and hang safety:** Bound every build or test command with a 5 to 10 min stall guard. When silent or hung, inspect active processes and locks, kill only the specific hung PID, and narrow scope or halt. Never use blanket kills such as `Stop-Process -Name node` or `pkill node`.
- **Semantic branch:** Work on one kebab-case branch matching `feat/*`, `fix/*`, `chore/*`, `refactor/*`, `test/*`, or `docs/*`. Never commit on `t3/*` or the default branch.

## Mode 1: Build and Quick Flow

1. **Work the frontier:** Quick Flow runs clear 1 to 2 file single-seam tasks without a DAG. For DAG epics, run unblocked slices sequentially, or dispatch disjoint slices touching separate files and seams in one parallel wave. Combine tightly coupled edits on one seam.
2. **Targeted verification only:** Scope compile, unit test, and format checks strictly to touched files or modules. Ban `--rerun-tasks`, `--no-daemon`, and per-slice full-repo suites unless a shared core seam requires it or the daemon is broken.
3. **Minimal diff and fresh proof:** Write only code and tests needed for the slice. Never claim pass from memory; run targeted checks after the final edit and observe fresh passing output before committing.
4. **Atomic commit:** Create one commit per slice:
   ```bash
   git commit -m "<type>(<scope>): <what this slice enables>"
   ```
5. **Subagent brief contents:** Pass slice goal, acceptance criteria, target files, targeted verification command, atomic commit command, hang guard, and the 3-line return format.
6. **Quiet report:** Subagent returns only modified files, verification status, and commit SHA plus message. Main thread logs:
   ```text
   Slice complete: <Slice Name> - <Commit SHA>
   Modified: <files> | Verification: <status>
   ```
7. **Transition:** Move immediately to Review mode after the final slice commits.

## Mode 2: Review

Run two sequential stages inside a fresh subagent inspecting `git diff origin/main...HEAD` or the active base branch.

1. **Stage 1, spec alignment:** Confirm every requirement, seam contract, and acceptance criterion is implemented. Flag missing edge behavior or scope creep before checking style.
2. **Stage 2, risk-scoped verification:** Run tests and lint covering changed modules and affected seams first. Expand to full-suite checks only when touching shared core, navigation, state seams, DB or migrations, concurrency, security boundaries, public API contracts, or baseline failures hiding regressions. Ban `--rerun-tasks` and `--no-daemon` unless recovering a corrupted cache or dead daemon.
3. **Test coverage and assertions:**
   - Assert against public module seams and API contracts, not private internals.
   - Keep a zero-mock default using real calls and data structures; mock only at true external boundaries.
   - Cover invalid inputs, boundary limits, and error paths.
4. **Quality, performance, and security:**
   - Minimal code matching repo conventions, with zero speculative abstractions or dead code.
   - Portability Test on comments: delete generic truisms that fit any repo; keep only project-specific invariants.
   - Performance: flag unbounded loops, N+1 query waterfalls, quadratic algorithms, and redundant allocations or serializations.
   - Security: verify trust-boundary validation, SQL, shell, and HTML injection prevention, and zero exposed secrets or credentials.
5. **Classify and report:** Tag findings as Blocker, Warning, or Suggestion. Return counts, `Verified at: <HEAD SHA>`, and exact surgical patches needed.
6. **Bounded loop and spiral breaker:** Track iteration count 1 to 4 and the active failure seam signature.
   - If 3 consecutive iterations fail on the identical failure seam, halt immediately, isolate the invalid assumption, and report to the user.
   - If blockers remain, count is below 4, and no spiral triggered, dispatch a surgical fix subagent with targeted checks and an atomic fix commit, then re-run Review.
   - If blockers remain after 4 iterations, halt and report remaining blockers.
7. **Pass and handoff:** On 0 blockers log `Review passed: 0 blockers, verified at <SHA>`. Run QA mode if live web UI flows changed, then pass the verified `HEAD` SHA to Launch mode so it skips duplicate full-suite runs.

## Mode 3: Launch

1. **Pre-flight:** Confirm clean `git status` and semantic branch naming with no `t3/*` or default branch.
2. **Skip duplicate runs:** If `HEAD` matches the exact Review mode verified SHA, skip re-running tests and lint. Otherwise run targeted checks for changed files, or full suite on high-risk seams. Stop on failure.
3. **Push:** Run `git push -u origin HEAD`. Halt on auth or network failure.
4. **Create or update PR:** Use host-native `pull_request_*` tools first and complete required PR linking. Use `gh` CLI fallback only when native PR tools are absent:
   - Write UTF-8 PR body to `.pr_description.md` using `## Overview`, `## Key Changes`, `## Verification`, and `## Notes`.
   - Enforce `humanize` with zero prose parentheses, emojis, or em or en dashes.
   - Check existing PR, then create or edit:
     ```bash
     gh pr view --json url,number
     ```
     If none exists, run `gh pr create --title "<Title>" --body-file .pr_description.md`.
     If one exists, run `gh pr edit --title "<Title>" --body-file .pr_description.md`.
   - Delete `.pr_description.md` immediately after publishing.
5. **Return:** Subagent returns only the PR URL. Main thread logs:
   ```text
   PR launched: <PR URL>
   ```

## Mode 4: Debug

Four-phase root-cause protocol inside a child subagent with zero guess-patching.

1. **Reproduce:** Run the exact failing test, route, or command first. Record exact error message, stack trace, and exit code before editing any file.
2. **Trace the seam:** Read backward from the failure site to where invalid state originates. Check `git log` or `git diff` for regressions.
3. **Single hypothesis and failing test:** State one falsifiable hypothesis. Write or extend a minimal targeted test asserting expected behavior and run it to watch it fail for the predicted reason.
4. **Surgical fix and proof:** Patch only the root seam. Re-run targeted checks, report fresh passing output, and commit atomically.

Guardrails:

- No shotgun edits across multiple files at once; test one hypothesis at a time.
- 3-strike circuit breaker halts if 3 consecutive hypotheses fail on the same seam and reports the broken assumption.
- Obey the 5 to 10 min stall guard and kill only specific hung PIDs.

Return a 3-line summary: root cause, modified files, and verified command output.

## Mode 5: QA

Verify live web interfaces end-to-end as a real user.

1. **Tool priority:** Use host-native `preview_*` tools first; fall back to Playwright or headless browser CLI only when host preview tools are absent or unsupported. Close every tab opened by the subagent before returning.
2. **User flows:** Walk primary journeys clicking real controls, filling forms, and asserting URL, DOM, and persisted state.
3. **Console and network:** Capture console errors, uncaught exceptions, and failed 4xx or 5xx network requests triggered during flows.
4. **Desktop and mobile fit:** Inspect `1280px` and `390px` viewports. Confirm `document.documentElement.scrollWidth <= window.innerWidth`, readable contrast, and accessible tap targets.
5. **Regression test lock:** When Playwright or an end-to-end suite exists in the repo, add or update a targeted test covering the verified flow and observe fresh passing output.

Return a 3-line summary: flows passed or failed, P0 to P1 blocker count with exact error or selector, and regression test path or status.

## Mode 6: Map

Turn unfamiliar repos, coupled seams, or large PRs into single-file interactive HTML diagrams via Scan, Map, Teach.

1. **Scan:** Inspect directory layout, manifests, entrypoints, import/export edges, or `git diff` targets without dumping raw file trees into chat.
2. **Map:** Group files into domain modules, surface public contracts and data flows, and flag high-coupling seams or circular dependencies.
3. **Teach:** Output a tailored interactive HTML diagram:
   - Codebase map: domain modules, entrypoints, and clickable dependency path tracing.
   - PR walkthrough: step-by-step visual diff showing changed seams, blast radius, and test coverage.
   - Architecture diagnosis: fan-in or fan-out hotspots and recommended split seams.
4. **Styling:** Read active `DESIGN.md` tokens, firewall, type scale, radii, nesting limits, motion, and bans live.
   - Bind standalone maps directly to `DESIGN.md` tokens and fonts.
   - Keep inline host renders transparent using neutral host chrome and restrained accent.
   - Wrap tables and wide SVGs in `overflow-x: auto` so desktop and `390px` viewports never clip.
