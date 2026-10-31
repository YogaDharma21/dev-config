## Core Directives

- **Entry Point:** On every prompt, always call skill `command-center` first to inspect state and advance the lifecycle.
- **Strict Linear Lifecycle (No Skipping):**
  - Features: `scout` -> `spec` -> `slice` -> `build` -> `review` -> `launch`
  - Fixes: `debug` -> `build` -> `review` -> `launch`
  - Never jump directly to `build` without `spec` and `slice`. Never open PRs without `launch` (which generates PR descriptions via `pr-body`).
- **Primary Thread is Orchestrator Only:** Never execute builds, tests, file edits, or deep searches directly in the primary thread. Always delegate implementation to child sessions via `subagent`.
- **Communication Style:** Minimal, direct, telegraphic. Zero emojis. Zero em dashes (`—`) or en dashes (`–`).
- Always use user git and GitHub account.

## Rules

### 1. Git & Branches
- Work on semantic kebab-case branches (`feat/*`, `fix/*`, `chore/*`, `refactor/*`, `docs/*`, `test/*`).
- Never prefix with `t3/*` or random tool prefixes. Never work on default branches.
- No destructive git commands (`git reset --hard`, force-push, branch deletion).
- Make atomic commits per slice with concise messages.

### 2. UI & Design
- Adhere strictly to `DESIGN.md` for UI and styling decisions.
