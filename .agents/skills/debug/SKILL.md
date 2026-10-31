---
name: debug
description: "Structured diagnostic loop to reproduce, isolate, patch, and verify bugs and performance regressions with minimal surface impact."
---

# Debug

Structured debugging workflow for defects, unexpected behavior, and performance regressions. Never make speculative changes without a reproduction.

## The 4-Step Diagnostic Loop

### 1. Reproduce
- Gather reproduction details: error messages, stack traces, input payloads, environment details.
- Write a minimal failing test or reproduction script that isolates the defect.
- Run the test to confirm it fails consistently and demonstrates the reported issue.

### 2. Isolate
- Trace execution from the failure point backward to the input boundary.
- Inspect state transitions, type coercions, and async timing.
- Formulate a single falsifiable hypothesis explaining why the bug occurs.
- Validate the hypothesis with targeted logs or debugger checks before editing logic.

### 3. Patch
- Write the minimal code change necessary to fix the root cause.
- Adhere to the lowest layer possible: fix at the seam where the invalid state originates, not by applying cosmetic null-checks downstream.
- Avoid wide refactoring while patching bugs.

### 4. Verify
- Run the reproduction test and confirm it passes cleanly.
- Run the full existing test suite to ensure zero regressions across the codebase.
- Remove any temporary debug logs or scaffolding.

## Thread Cleanliness and Sub-Agent Delegation

- For complex diagnostic reproductions, test runs, or exploratory log tracing, dispatch a `subagent` (`agent: "general"` or `explore`) to do the heavy investigation.
- Keep the primary thread clean: report only the confirmed root cause, proposed minimal patch, and verification status.

## Process and Port Safety

When diagnosing hung processes, port collisions, or restarting local servers:
- **Protected services:** 9router runs on port 20128 (process: `node`). Never terminate port 20128 or its process.
- **No blanket kills:** Never run `Stop-Process -Name node`, `Stop-Process -Name pnpm`, `taskkill /IM node.exe`, or `pkill node`.
- **Targeted PID only:** Terminate only the specific process ID spawned by the failing command (`Stop-Process -Id <PID> -Force`).
- **Port inspection:** Verify the owning process before freeing any application port. Never kill processes blindly.
