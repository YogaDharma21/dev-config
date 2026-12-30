# Dev Config

Development environment configurations, editor settings, and agent workflows.

## Contents

- **`AGENTS.md`**: Core directives, `orchestrate` front-door routing, and the 6-skill directory.
- **`DESIGN.md`**: Dark-first UI design system and styling tokens.
- **`.agents/skills/`**: Six flat portable domain skills using host-native tools and interactive HTML visuals.
- **`scripts/check-drift.ps1`**: Drift check for junctions, repository references, and global instruction parity.
- **`vscode/settings.json`**: Visual Studio Code configuration.
- **`zed/settings.json`**: Zed editor configuration.
- **`powershell/powershell.ps1`**: PowerShell profile and theme customization.

## Task Routing

Route messy, informal, multi-step, or ambiguous prompts through `orchestrate` without needing manual skill names. Clear, non-destructive asks run end to end; ambiguity, structural rewrites, visual restyles, and destructive edits pause once for confirmation.

| Skill | Role |
| --- | --- |
| `orchestrate` | Front-door router across General, Code, Design, and Office work |
| `humanize` | Plain, natural, low-jargon replies and prose with clean punctuation and short ADHD-friendly answers |
| `code` | Quick Flow, DAG slice builds, 2-stage reviews, PR launches, root-cause debugging, live QA, and HTML maps |
| `design` | UI design, audits, polish, and throwaway interactive HTML prototypes anchored to `DESIGN.md` or app tokens |
| `office` | Creates, inspects, and edits `.docx`, `.xlsx`, `.pptx`, `.pdf`, Notion pages, reports, and slides |
| `setup` | Bootstraps or syncs `AGENTS.md` or `CLAUDE.md` and optional `DESIGN.md` with source preservation |

General non-code work skips git branches, builds, tests, and PRs. Work runs directly on the main thread by default; spawn child subagents only when the user explicitly asks.

## Core Engineering Principles

1. **Think Before Acting:** Lock intent, assumptions, and trade-offs before implementing.
2. **Preserve Sources:** Keep existing source files, templates, styles, schemas, and repo instructions intact unless asked to change them.
3. **Simplicity First:** Ship the minimum solution that solves the problem. No speculative scaffolding or unrequested abstractions.
4. **Surgical Changes:** Touch only what the task requires. No drive-by refactoring of unrelated code.
5. **Goal-Driven Execution:** Convert tasks into verifiable criteria and verify before finishing.

## Setup & Usage

### 1. Editor Configurations

- **VS Code:** Copy `vscode/settings.json` to:
  - Windows: `%APPDATA%\Code\User\settings.json`
  - macOS/Linux: `~/.config/Code/User/settings.json`
- **Zed:** Copy `zed/settings.json` to:
  - Windows: `%APPDATA%\Zed\settings.json`
  - macOS/Linux: `~/.config/zed/settings.json`

### 2. PowerShell Profile

Copy `powershell/powershell.ps1` into your PowerShell profile path:

```powershell
Copy-Item powershell/powershell.ps1 $PROFILE -Force
```

### 3. Agent Skills Suite

Run `setup` in any repository to bootstrap or sync `AGENTS.md` or `CLAUDE.md` while preserving existing repo rules, and copy `DESIGN.md` when the repository has a UI.

### 4. Drift Check

Verify junctions, repository references, and global instruction parity from the repo root:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/check-drift.ps1
```

Pass `-SkipGlobal` for pre-merge branch checks before updating global links:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/check-drift.ps1 -SkipGlobal
```
