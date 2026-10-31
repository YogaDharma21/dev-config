---
name: build
description: "Incrementally implement tasks from the frontier DAG using test-first verification and atomic commits."
---

# Build

Implement the task graph incrementally. Never build entire features in one monolithic diff. Complete, verify, and commit one vertical slice at a time until the frontier clears.

## Incremental Execution Rules

1. **Work the frontier:** Always select an open, unblocked slice from the task graph.
2. **Never batch-deliver:** Finish one slice completely (tests passing, clean diff) before starting the next.
3. **Commit per slice:** Make atomic commits using your git and GitHub credentials. Keep commit messages concise and focused on what that slice enables. No emojis, no em dashes.
4. **Semantic branch names:** Use semantic kebab-case branch names with standard prefixes: `feat/*`, `fix/*`, `chore/*`, `refactor/*`, `docs/*`, `test/*` (e.g. `feat/session-store`, `fix/login-redirect`). Never prefix branches with `t3/*` or tool names.
5. **Clean seams:** Keep changes localized to planned module seams. Do not refactor unrelated code.
6. **Process safety:** Never run blanket process kill commands (`Stop-Process -Name node`, `Stop-Process -Name pnpm`, `taskkill /IM node.exe`) when builds or package installs stall. If a command hangs, kill only its specific PID (`Stop-Process -Id <PID> -Force`). Never touch port 20128 (9router).

## Step-by-Step Flow

1. Review active spec and open task slices from conversation context.
2. Pick the next unblocked slice on the frontier.
3. Call the `test` skill to write a minimal failing assertion or test verifying the target behavior.
4. Write the minimal production code needed to pass the test.
5. Confirm test suite runs green.
6. Commit the changes:
   ```bash
   git add <modified-files>
   git commit -m "<type>(<scope>): <what this slice enables>"
   ```
7. Mark the slice complete in conversation.
8. If unblocked slices remain, repeat from step 2.
9. When all slices are complete, invoke `review` to inspect the full branch before merge.
