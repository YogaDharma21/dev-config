---
name: launch
description: "Publish pull requests via subagent, verifying tests, pushing branch, and managing GitHub PR descriptions."
---

# Launch

Package and deliver completed work. Launch runs in a subagent immediately after `review` passes, ensuring the main thread stays clean and receives only the final pull request link.

## Execution Model

The orchestrator dispatches a child subagent (`agent: "general"`) with `humanize` enforced to perform all pre-flight checks, push to remote, and manage the GitHub PR.

## Subagent Process

1. **Pre-flight verification:**
   - Confirm working tree is clean (`git status`).
   - Confirm branch uses semantic naming (`feat/*`, `fix/*`, `chore/*`, `refactor/*`, `test/*`, `docs/*`). Never use `t3/*`.
   - Run repository test and lint suites. Stop if anything fails.

2. **Push to remote:**
   ```bash
   git push -u origin HEAD
   ```

3. **Prepare PR description:**
   - Follow standard PR format:
     - `## Overview`: 1-2 concise sentences.
     - `## Key Changes`: Bulleted architectural and behavioral changes.
     - `## Verification`: Exact tests run and results.
     - `## Notes`: Optional operational notes or trade-offs.
   - Zero emojis, zero em dashes.
   - Write content to `.pr_description.md` (UTF-8) to avoid PowerShell escaping errors.

4. **Create or update PR:**
   - Check if PR exists:
     ```bash
     gh pr view --json url,number
     ```
   - If no PR exists:
     ```bash
     gh pr create --title "<Title>" --body-file .pr_description.md
     ```
   - If PR already exists:
     ```bash
     gh pr edit --title "<Title>" --body-file .pr_description.md
     ```

5. **Clean up & return:**
   - Remove `.pr_description.md`.
   - Return only the resulting PR URL.

## Main Thread Output

Upon subagent completion, the orchestrator outputs a single line with the PR link:
`PR launched: <PR URL>`
