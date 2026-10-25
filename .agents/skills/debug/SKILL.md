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
