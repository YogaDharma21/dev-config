---
name: test
description: "Test-first verification with minimal assertions. Focuses on seam behavior and edge cases without unnecessary mocks or overhead."
---

# Test

Verify behavior test-first. Keep tests small, runnable, and tightly bound to external seams rather than internal implementation details.

## Principles

- **Red-Green-Refactor:** Write the failing check before writing production code.
- **Seams over units:** Assert against public module interfaces and API boundaries. Avoid testing private functions directly.
- **Zero mock default:** Test with real data structures and real calls where possible. Use mocks only at genuine external boundaries (third-party network APIs, external auth providers).
- **Edge cases first:** Include tests for invalid inputs, missing keys, boundary limits, and error paths.
- **Runnable check:** Prefer the simplest runnable test file or assertion framework already installed in the repo.
- **Process safety:** If a test runner or script hangs or times out, terminate only that specific test process by PID (`Stop-Process -Id <PID> -Force`). Never run blanket `Stop-Process -Name node` or touch port 20128.

## Process

1. Identify the input and expected output for the target seam.
2. Write a minimal test case asserting the desired behavior.
3. Run the test command and verify it fails for the expected reason:
   - Command fails, syntax error, or assertion mismatch.
4. Hand control back to implementation to make it pass.
5. Once code is added, run the test again to verify it passes cleanly.
6. Verify existing test suites in the repository remain green.
