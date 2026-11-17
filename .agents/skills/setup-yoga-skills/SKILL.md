---
name: setup-yoga-skills
description: "Configure repository for yoga-skills suite. Sets up lightweight and 5-step lifecycles, humanize style, PR standards, and DESIGN.md."
---

# Setup Yoga Skills

Scaffold per-repository configuration for the yoga-skills workflow and design system. Run once when setting up a repository.

## What It Configures

1. **Agent Instructions:** Scaffolds or updates `AGENTS.md` (or `CLAUDE.md` if already present; never creates both, never touches `README.md`).
2. **Design System:** Scaffolds `DESIGN.md` and `BLUEPRINTS.md` for repositories containing user interfaces. Non-UI projects are exempt.

## Process

### 1. Explore Environment
- Run `git remote -v` to detect repository origin and account settings.
- Check if `AGENTS.md` or `CLAUDE.md` exists at repository root.
- Detect whether the project has a frontend or user interface (e.g. web, mobile, UI components).

### 2. Scaffold AGENTS.md / CLAUDE.md
- Target file selection:
  - If `CLAUDE.md` exists: update `CLAUDE.md`.
  - Else: create or update `AGENTS.md`.
  - Never modify `README.md`.
- Copy or synchronize directives from `reference/AGENTS.md` into the target file.

### 3. Scaffold DESIGN.md & BLUEPRINTS.md (UI Projects Only)
- For projects with user interfaces:
  - Copy `reference/DESIGN.md` to repository root if missing or out of date.
  - Copy `reference/BLUEPRINTS.md` to repository root if missing or out of date.
- For non-UI projects (CLI, backend, configs), skip `DESIGN.md` scaffolding.

### 4. Verification
- Confirm `AGENTS.md` (or `CLAUDE.md`) exists and matches directives.
- Confirm `DESIGN.md` exists only if the project includes a user interface.
