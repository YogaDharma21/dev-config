---
name: launch
description: "Finalize completed work, verify tests and git state, invoke pr-body, and publish pull requests using GitHub CLI."
---

# Launch

Package and deliver completed work. Ensure verification is green, prepare high-signal pull request evidence via `pr-body`, and push changes to remote.

## Pre-Launch Checks

1. Verify working directory is clean: `git status`.
2. Ensure branch has a semantic kebab-case name with standard prefixes: `feat/*`, `fix/*`, `chore/*`, `refactor/*`, `docs/*`, `test/*` (e.g. `feat/user-auth`, `fix/token-expiry`). Never use `t3/*` or tool prefixes.
3. Run the repository test and lint suite to ensure green checks locally.
4. Confirm all planned task slices are complete.
5. Confirm `review` has run and all blocker findings are resolved.

## Publishing Steps

1. Push the branch using your configured git and GitHub account:
   ```bash
   git push -u origin HEAD
   ```
2. Call the `pr-body` skill to generate the PR description:
   - Follow the pragmatic template: Overview, Key Changes, Verification, Notes.
   - Zero emojis, zero em dashes (`—`) or en dashes (`–`).
   - Write the content to `.pr_description.md` (UTF-8).
3. PR Creation and Update (PowerShell safe):
   - Check if a PR already exists for the current branch:
     ```bash
     gh pr view --json url,number
     ```
   - If no PR exists:
     ```bash
     gh pr create --title "<Title>" --body-file .pr_description.md
     ```
   - If a PR already exists:
     ```bash
     gh pr edit --title "<Title>" --body-file .pr_description.md
     ```
   - Never create a duplicate or draft PR for the same branch.
4. Clean up temporary file:
   - Remove `.pr_description.md` once the PR is created or updated.
5. Output the PR link to the user.
