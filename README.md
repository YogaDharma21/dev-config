# Dev Config

Development environment configurations, editor settings, and agent workflows.

## Contents

- **`AGENTS.md`**: Core agent instructions, rules, and canonical 5-step lifecycle.
- **`DESIGN.md`**: Dark-first UI design system and styling tokens.
- **`.agents/skills/`**: Custom agent skills suite.
- **`vscode/settings.json`**: Visual Studio Code configuration.
- **`zed/settings.json`**: Zed editor configuration.
- **`powershell/powershell.ps1`**: PowerShell profile and theme customization.

## Lifecycles

### 1. Lightweight Task Path (Single-Thread / Direct)

For small fixes, chores, config changes, or tasks touching < 3 files:
- Executed directly in the main thread with zero subagent ceremony.
- Inspect, surgically edit, verify with tests, and commit atomically.

### 2. The Canonical 5-Step Lifecycle (Complex Features)

For non-trivial features and multi-slice architecture:

`scout` -> `spec` -> `build` -> `review` -> `launch`

1. **`scout` (Main Thread):** Inspects codebase, interviews user via `ask_question` tool with multi-choice options, locks destination, visual flow, and trade-offs before planning.
2. **`spec` (Subagent):** Drafts lean technical specification, simple visual diagram, and right-sized vertical slice DAG. Collects user feedback in main thread.
3. **`build` (Subagents):** Implements slices sequentially with minimal code, fast targeted verification (bounded against hangs), and atomic commits. Main thread reports concise 2-3 line slice summary.
4. **`review` (Subagent):** Verifies scoped/risk-adjusted tests and inspects code along quality, performance, and security. Autonomous fix loop with build up to hard cap of 4 iterations; records verified SHA.
5. **`launch` (Subagent):** Checks git status, skips redundant test re-runs if `HEAD` already passed `review`, pushes branch, and manages PR via `.pr_description.md` (UTF-8). Outputs PR URL to main thread.

## Core Engineering Principles

Derived from Karpathy observations on agentic coding:

1. **Think Before Coding:** Settle assumptions, domain terms, and trade-offs in `scout` before writing code.
2. **Simplicity First:** Minimum code that solves the problem. No speculative scaffolding or unrequested abstractions.
3. **Surgical Changes:** Touch only what you must. No drive-by refactoring of unrelated code. Clean up your own mess.
4. **Goal-Driven Execution:** Transform tasks into verifiable criteria. Test first and loop autonomously until verified.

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

Run `setup-yoga-skills` in any repository to scaffold `AGENTS.md` directives and `DESIGN.md`.
