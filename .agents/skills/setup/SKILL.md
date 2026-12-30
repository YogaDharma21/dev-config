---
name: setup
description: "Bootstrap or sync repository AGENTS.md or CLAUDE.md and optional DESIGN.md while preserving existing repo instructions and verifying drift."
---

# Setup

Bootstrap or sync per-repository instructions and optional `DESIGN.md` from `.agents/skills/setup/reference/`. Run once per repository or when directives drift.

## Execution Model

Run workspace inspection, file edits, and drift checks directly on the main thread with `humanize` enforced. Use a child subagent only when the user explicitly asks. Keep replies limited to the final summary or empty-workspace question.

## Invariants

1. Update `CLAUDE.md` if it exists; otherwise create or update `AGENTS.md`. Never create both files in the same repository.
2. Never modify `README.md`.
3. Copy `.agents/skills/setup/reference/DESIGN.md` only for repositories with a frontend or user interface. Skip `DESIGN.md` for CLI, backend, or config-only repositories.
4. Preserve all existing source rules: when `AGENTS.md` or `CLAUDE.md` already exists, keep every repo-specific rule, command, and convention intact. Merge or update only the yoga-skills directive block.

## Process

### 1. Inspect Workspace
- Check whether `AGENTS.md` or `CLAUDE.md` exists at the repository root.
- If `.git` exists, run `git remote -v` to check origin and account context.
- Outside a git repository or in an empty workspace, skip `git remote -v` and continue directly.
- Detect UI presence from frontend, mobile, or component files.

### 2. Sync Agent Instructions
- Choose `CLAUDE.md` when present; else choose `AGENTS.md`.
- Read `.agents/skills/setup/reference/AGENTS.md`.
- If the target file is missing, copy `.agents/skills/setup/reference/AGENTS.md` into it.
- If the target file exists, merge or update only the yoga-skills directive block while preserving all repo-specific rules, commands, and conventions verbatim.
- Leave `README.md` untouched.

### 3. Sync DESIGN.md for UI Repositories
- Detected UI repository: copy `.agents/skills/setup/reference/DESIGN.md` to root if missing or out of date. When `DESIGN.md` already carries custom app tokens, ask before overwriting or restyling.
- Detected non-UI repository: skip `DESIGN.md`.
- Empty or unclear workspace: ask via the active host question tool whether to include `DESIGN.md`, placing the include option first, then act on the answer.

### 4. Post-Setup Verification
- Confirm exactly one of `AGENTS.md` or `CLAUDE.md` exists and contains the synced directive block alongside all preserved repo-specific sections.
- Confirm `DESIGN.md` exists only when the repository includes a UI or the user chose to include it.
- From the `_dev-config` repo root, run `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/check-drift.ps1` to verify junctions, repo references, and global instruction parity.
- In pre-merge branch checks before merging `_dev-config` changes, add `-SkipGlobal`.
- Report changed paths, preserved sections, and drift-check results in 3 lines or fewer.
