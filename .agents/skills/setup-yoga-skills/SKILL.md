---
name: setup-yoga-skills
description: "Configure repository for yoga-skills suite. Wires always-on humanize, command-center lifecycle, clean semantic branch rules, PR standards, and DESIGN.md into repository root."
---

# Setup Yoga Skills

Scaffold per-repository configuration for the yoga-skills workflow and design system. Run once when setting up a repository.

## What It Configures

1. **Agent Instructions:** Updates `AGENTS.md` (or `CLAUDE.md` if already present; never creates both, never touches `README.md`).
2. **Environment Baseline:** Detects repository git remote and account configuration.
3. **Design System:** Scaffolds or updates `DESIGN.md` at repository root with complete dark-first styling tokens, fonts, and component blueprints.

## Process

### 1. Explore Environment
- Run `git remote -v` to detect repository origin.
- Check if `AGENTS.md` or `CLAUDE.md` exists at repository root.
- Check if `DESIGN.md` exists at repository root.

### 2. Update AGENTS.md / CLAUDE.md
Target file selection:
- If `CLAUDE.md` exists: edit `CLAUDE.md`.
- Else: create or edit `AGENTS.md`.
- Never modify `README.md`.

Write or ensure the following configuration is present:

```markdown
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
```

### 3. Scaffold DESIGN.md
- Ensure `DESIGN.md` exists at repository root.
- Copy contents from `reference/DESIGN.md` into `DESIGN.md` at root if missing or out of date.

### 4. Verification
- Confirm agent instruction file exists and includes the directives and rules.
- Confirm `DESIGN.md` exists at repository root.
