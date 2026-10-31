## Core Directives

- **Primary Thread is Orchestrator Only:** Never run builds, tests, file edits, or heavy searches in the primary thread. Always delegate implementation and diagnostic tasks to child sessions via `subagent`.
- **Skill Dispatch:** Dispatch dedicated skills (`command-center`, `build`, `launch`, `review`, `debug`, `test`, `pr-body`) when entering their respective lifecycle stages. Do not duplicate skill workflows inline.
- **Communication Style:** High compression, direct, telegraphic. Zero emojis. Zero em dashes (`—`) or en dashes (`–`).
- Always use user git and GitHub account.

## Rules

### 1. Git & Branches
- Work on semantic kebab-case branches (`feat/*`, `fix/*`, `chore/*`, `refactor/*`, `docs/*`, `test/*`).
- Never prefix with `t3/*` or random tool prefixes. Never work on default branches.
- No destructive git commands (`git reset --hard`, force-push, branch deletion).
- Make atomic commits per slice with concise messages.

### 2. UI & Design
- Adhere strictly to `DESIGN.md` for UI and styling decisions.
