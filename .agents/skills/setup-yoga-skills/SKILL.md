---
name: setup-yoga-skills
description: "Configure repository for yoga-skills suite. Sets up 2-lane task routing, skill directory, humanize style, PR standards, and DESIGN.md."
---

# Setup Yoga Skills

Scaffold per-repository configuration for the yoga-skills workflow and design system. Run once when setting up a repository.

## Execution Model

Run workspace inspection and file scaffolding inside a child subagent using the host's native delegation tool with `humanize` enforced, keeping the main thread limited to the final scaffold summary or empty-workspace confirmation.

## What It Configures

1. **Agent Instructions:** Scaffolds or updates `AGENTS.md` (or `CLAUDE.md` if already present; never creates both, never touches `README.md`).
2. **Design System:** Scaffolds `DESIGN.md` for repositories containing user interfaces. Non-UI projects are exempt.

## Process

### 1. Explore Environment
- Check if `AGENTS.md` or `CLAUDE.md` exists at the workspace root.
- If inside a git repository, run `git remote -v` to detect origin and account settings.
- Detect whether the project has a frontend or user interface (e.g. web, mobile, UI components).
- **Empty / non-git fallback:** If the workspace has no `.git` directory or no project files, skip `git remote -v` and proceed directly to step 2 in the current workspace instead of halting.

### 2. Scaffold AGENTS.md / CLAUDE.md
- Target file selection:
  - If `CLAUDE.md` exists: update `CLAUDE.md`.
  - Else: create or update `AGENTS.md`.
  - Never modify `README.md`.
- Copy or synchronize directives from `reference/AGENTS.md` into the target file.

### 3. Scaffold DESIGN.md (UI Projects Only)
- Detected UI project: copy `reference/DESIGN.md` to root if missing or out of date.
- Detected non-UI project (CLI, backend, configs): skip `DESIGN.md` scaffolding.
- **Empty / unclear workspace fallback:** If no project files exist to detect UI presence, ask via the active host's question tool (multi-select enabled where supported, or a concise inline choice) whether to include `DESIGN.md`, with `Include DESIGN.md (Recommended)` as the top option, then scaffold accordingly.

### 4. Verification
- Confirm `AGENTS.md` (or `CLAUDE.md`) exists and matches directives.
- Confirm `DESIGN.md` exists only if the project includes a UI or the user selected it.
