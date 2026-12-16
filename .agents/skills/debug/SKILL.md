---
name: debug
description: "Four-phase root-cause debugging in a subagent: reproduce failure, trace seam, prove failing test, and ship verified fix."
---

# Debug

Isolate and fix bugs systematically without guess-patching. All reproduction, tracing, patching, and test runs execute inside a child subagent so the main thread sees only the root cause, commit SHA, and fresh verification status.

## Execution Model

Dispatch a child subagent using the host's native delegation tool with `humanize` enforced and runtime hang guards active. The main thread receives a 3-line outcome only: root cause, modified files, and verified command output.

## Four-Phase Protocol

1. **Reproduce:** Run the exact failing test, route, or command first. Record the exact error message, stack trace, and exit code. Never edit code before observing the failure.
2. **Trace the seam:** Read backward from the failure site to the boundary where invalid state or data originates. Check `git log` or `git diff` if the bug is a regression.
3. **Single hypothesis and failing test:** Form one falsifiable hypothesis for the root cause. Write or extend a minimal targeted test asserting the expected behavior and run it to watch it fail for the predicted reason.
4. **Surgical fix and proof:** Apply the minimum edit at the root seam. Re-run the targeted test and affected module checks immediately, paste the fresh passing command result in the subagent summary, and commit atomically.

## Guardrails

- **No shotgun fixes:** Never stack speculative edits across multiple files at once. Test one hypothesis at a time.
- **3-strike circuit breaker:** If 3 consecutive hypotheses fail on the same failure seam, stop patching immediately and report the broken assumption to the user.
- **Process safety:** Bound every command with a 5-10 min stall guard and kill only specific hung PIDs.
