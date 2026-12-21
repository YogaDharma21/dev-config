# Dev Config

Development environment configurations, editor settings, and agent workflows.

## Contents

- **`AGENTS.md`**: Core directives, 2-lane task router, and skill directory.
- **`DESIGN.md`**: Dark-first UI design system and styling tokens.
- **`.agents/skills/`**: Portable agent skills suite using host-native tools and interactive HTML visuals.
- **`vscode/settings.json`**: Visual Studio Code configuration.
- **`zed/settings.json`**: Zed editor configuration.
- **`powershell/powershell.ps1`**: PowerShell profile and theme customization.

## Task Routing

### 1. General Non-Code

For research, writing, analysis, brainstorming, or non-repo decisions:
- Skips git branches, builds, tests, and PRs.
- Applies `humanize` directly for clear asks, or runs `scout` -> `spec` when ambiguous or multi-step, outputting interactive HTML visuals when supported by the host.

### 2. Code and All Repo Work

For all repository changes:

`scout` -> `spec` -> `build` -> `review` -> `launch`

1. **`scout`, Main Thread:** Inspects codebase, interviews user via the host's question tool with multi-choice options, locks destination, visual flow, and trade-offs before planning.
2. **`spec`, Subagent:** Drafts lean technical specification, interactive HTML visual, and right-sized vertical slice DAG. Collects user feedback in main thread.
3. **`build`, Subagents:** Implements slices sequentially with minimal code, fast targeted verification bounded against hangs, and atomic commits. Main thread reports concise 2-3 line slice summary.
4. **`review`, Subagent:** Verifies scoped/risk-adjusted tests and inspects code along quality, performance, and security. Autonomous fix loop with build up to hard cap of 4 iterations; records verified SHA.
5. **`launch`, Subagent:** Checks git status, skips redundant test re-runs if `HEAD` already passed `review`, pushes branch, and manages PR via host PR tools or `gh` CLI using `.pr_description.md`. Outputs PR URL to main thread.

Use `yolo` to run the Code flow unattended, Quick Flow from `scout` to `build` for tiny single-seam fixes, `prototype` during `scout` for throwaway responsive HTML hosted on Netlify, `debug` for root-cause bug isolation, `design-craft` for UI audits and polish, `map` for interactive repo diagrams, and `qa` for live browser verification. Heavy work runs in subagents so the main thread stays clean.

## Core Engineering Principles

1. **Think Before Acting:** Settle assumptions, domain terms, and trade-offs in `scout` before implementing.
2. **Simplicity First:** Minimum solution that solves the problem. No speculative scaffolding or unrequested abstractions.
3. **Surgical Changes:** Touch only what you must. No drive-by refactoring of unrelated code. Clean up your own mess.
4. **Goal-Driven Execution:** Transform tasks into verifiable criteria and verify before finishing.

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
