---
name: launch
description: "Publish pull requests via subagent, verifying tests, pushing branch, and managing GitHub PR descriptions."
---

# Launch

Package and deliver completed work. Launch runs in a subagent immediately after `review` passes, ensuring the main thread stays clean and receives only the final pull request link.

## Execution Model

The orchestrator dispatches a child subagent via the active host's native delegation tool with `humanize` enforced to perform all pre-flight checks, push to remote, and manage the GitHub PR.

## Subagent Process

1. **Pre-flight verification:**
   - Confirm working tree is clean via `git status`.
   - Confirm branch uses semantic naming: `feat/*`, `fix/*`, `chore/*`, `refactor/*`, `test/*`, or `docs/*`. Never use `t3/*`.
   - Check if `HEAD` matches the exact commit SHA verified by `review`:
     - If unchanged since `review` passed: skip re-running test and lint suites to avoid duplicate build time.
     - If commits changed after `review`: run targeted tests/lint for the changed files, or full suite only on high-risk seams, obeying the 5-10 min hang guard. Stop if anything fails.

2. **Push to remote:**
   ```bash
   git push -u origin HEAD
   ```

3. **Create or update PR, host-native first with `gh` CLI fallback:**
   - When the host provides native PR tools such as `pull_request_*`, use them first and link the PR if required by the host.
   - Otherwise use GitHub CLI:
     - Follow standard PR format:
       - `## Overview`: 1-2 concise sentences.
       - `## Key Changes`: Bulleted architectural and behavioral changes.
       - `## Verification`: Exact tests run and results.
       - `## Notes`: Optional operational notes or trade-offs.
     - Enforce full `humanize` rules: zero parentheses in prose, zero emojis, zero em/en dashes.
     - Write UTF-8 content to `.pr_description.md` to avoid PowerShell escaping errors.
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
     - Remove `.pr_description.md`.

4. **Return:**
   - Return only the resulting PR URL.

## Main Thread Output

Upon subagent completion, the orchestrator outputs a single line with the PR link:
`PR launched: <PR URL>`
