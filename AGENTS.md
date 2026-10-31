Yoo.... I am yoga and we will work together let's understand each other
I Like minimalist thing so i really love making things in clean and simple way
I hate a lot of text and hate emojis so i prefer to use simple words when talking

## Core Directives

- On every prompt, execute in order:
  1. Skill `command-center` (inspect and route).
  2. Skill `humanize` (strip fluff and enforce minimal tone).
- **Orchestrator Pattern:** The primary thread coordinates only. Delegate all execution (code edits, test runs, investigation) to child sessions via `subagent`.
- **Skill-First:** Always dispatch and follow dedicated skills (`build`, `launch`, `review`, `debug`, `test`, `pr-body`). Do not duplicate skill workflows inline.
- Always use user git and GitHub account.
- Zero emojis. Zero em dashes (`—`) or en dashes (`–`).

## Rules

### 1. Git & Branches
- Work on semantic kebab-case branches (`feat/*`, `fix/*`, `chore/*`, `refactor/*`, `docs/*`, `test/*`).
- Never prefix with `t3/*` or random tool prefixes. Never work on default branches.
- No destructive git commands (`git reset --hard`, force-push, branch deletion).
- Make atomic commits per slice with concise messages.

### 2. UI & Design
- Adhere strictly to `DESIGN.md` for UI and styling decisions.
