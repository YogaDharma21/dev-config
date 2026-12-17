---
name: review
description: "Inspect branch changes in a subagent combining test suite verification and code review across quality, performance, and security with a bounded fix loop."
---

# Review

Inspect code changes across two sequential stages inside a subagent immediately following `build`, with `humanize` enforced.

## Inspection Stages

### Stage 1: Spec Alignment
- Verify every requirement, seam contract, and acceptance criterion from `scout` or `spec` is implemented.
- Flag missing edge behavior or unrequested scope creep before evaluating style.

### Stage 2: Engineering Verification

### 1. Test Verification & Seam Coverage
- Default to fast, risk-scoped verification: run tests and lint/format checks covering changed modules and affected seams first.
- Slow down and expand to broader or full-suite checks only when speed risks missed defects across shared core, navigation, state seams, DB/migrations, concurrency, security boundaries, or pre-existing baseline failures that obscure regressions.
- Never pass `--rerun-tasks` or `--no-daemon` unless recovering a corrupted cache or dead daemon.
- Confirm tests assert against public module seams and API boundaries, not private internals.
- Enforce zero-mock default: real calls and data structures where possible; mocks only at true external boundaries.
- Check edge case coverage: invalid inputs, boundary limits, and error paths.

### 2. Code Quality & Simplicity
- Adheres to existing patterns and conventions.
- Minimal code: zero speculative abstractions, zero dead code.
- Enforce `humanize` across code comments, changed docs, and UI copy: zero parentheses in prose, zero emojis, zero em/en dashes.
- Pass Portability Test: zero boilerplate comments that state generic truisms or could belong in any codebase. Comments must explain concrete project-specific invariants or be removed.

### 3. Performance
- No unbounded loops, N+1 query waterfalls, or quadratic algorithms.
- No redundant object allocations or repeated serializations.

### 4. Security
- Strict input validation at trust boundaries.
- Injection prevention across SQL, shell, and HTML.
- No exposed secrets, tokens, or credentials.

## Subagent Execution & Bounded Loop

Review and any necessary fixes run in subagents to keep the main thread clean. A hard iteration limit prevents infinite loops.

1. **Dispatch review subagent:**
   - Enforce full `humanize` rules in subagent prompt and enforce hang/process safety with a 5-10 min stall guard, killing only specific hung PIDs.
   - Inspect `git diff origin/main...HEAD` or the active base branch and run risk-scoped tests and lint.
   - Categorize findings: Blocker, Warning, or Suggestion.
   - Return finding counts, `Verified at: <HEAD SHA>`, and specific patches needed.

2. **Loop guard capped at 4 iterations & Debug Spiral Guard:**
   - Track iteration count `loop_count = 1..4` and failure seam signature.
   - **Debug spiral circuit breaker:** If 3 consecutive iterations fail on the identical failure seam, such as the same test assertion, stack trace, or compiler error, stop autonomous patching immediately. Do not burn remaining iterations. Isolate the invalid architectural assumption and report the blocker directly to the user in the main thread for guidance.
   - If blocker findings exist, `loop_count < 4`, and the failure seam is not in a debug spiral:
     - Dispatch a child subagent via the host's delegation tool to apply the targeted surgical fix, run verification tests, and make an atomic fix commit.
     - Increment `loop_count` and re-run review subagent.
   - If blocker findings remain after 4 iterations:
     - Stop the loop to prevent runaway execution.
     - Report remaining blockers directly to the user in the main thread for guidance.

3. **Pass & transition:**
   - When 0 blocker findings remain:
     - Orchestrator reports one line: `Review passed: 0 blockers, verified at <SHA>`.
     - Run `qa` in a subagent if live web UI flows changed; otherwise transition immediately to `launch` in a subagent, passing the verified `HEAD` SHA so `launch` skips duplicate full-suite re-runs.
