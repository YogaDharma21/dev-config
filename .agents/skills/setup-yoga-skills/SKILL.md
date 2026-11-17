---
name: setup-yoga-skills
description: "Configure repository for yoga-skills suite. Sets up always-on humanize, 5-step lifecycle, subagent orchestrator rules, PR standards, and DESIGN.md."
---

# Setup Yoga Skills

Scaffold per-repository configuration for the yoga-skills workflow and design system. Run once when setting up a repository.

## What It Configures

1. **Agent Instructions:** Updates `AGENTS.md` (or `CLAUDE.md` if already present; never creates both, never touches `README.md`).
2. **Environment Baseline:** Detects repository git remote and account configuration.
3. **Design System:** Scaffolds or updates `DESIGN.md` at repository root with dark-first styling tokens and component blueprints.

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
## Core Directives

- Always apply humanize style: minimal words, zero fluff, zero emojis, zero em dashes.
- Lead with the action: line 1 gives command, file path, code diff, or concrete answer.
- Every subagent prompt must enforce `humanize` from the start.
- Always use my git and github account for git and github operations.
- Give important links in response when necessary.

## Lifecycles

### Lightweight Task Path (Single-Thread / Direct)

Used for small fixes, chores, single-file refactors, config edits, or tasks touching < 3 files:
- Execute directly in the main thread without subagent ceremony.
- Inspect, make surgical edits, verify with tests/lint, and commit atomically.
- Settle any ambiguity directly with a quick question; skip `scout`/`spec` subagents unless the task expands into complex architecture.

### Canonical 5-Step Lifecycle (Default for Complex Features)

Default interactive flow for tasks:
`scout` -> `spec` -> `build` -> `review` -> `launch`

#### 1. scout (Main Thread)
- Think before coding: inspect codebase first; never ask questions the code already answers.
- Interview user via `ask_question` tool with high-signal questions.
- Always set `is_multi_select: true` to allow multiple selections. Never force single-select radio buttons.
- Always support custom input: include an option for personal thoughts (e.g. `Custom (specify own answer)`) so the user can always type custom direction.
- Cap multiple-choice options at 5 items, placing `(Recommended)` on the top option.
- Settle destination, trade-offs, and scope boundaries before moving forward.

#### 2. spec (Subagent)
- Runs in a child subagent (`general`) with `humanize` enforced.
- Produces lean technical specification and vertical slice DAG with verifiable success criteria.
- Displays plan to user in main thread; refines with user feedback until approved.

#### 3. build (Subagents)
- Runs in child subagents (`general`) per slice with `humanize` enforced.
- Simplicity first and surgical changes: implement minimal code, write test-first checks at seams, touch only what is needed.
- Creates atomic commits: `<type>(<scope>): <what this enables>`.
- Main thread stays clean: outputs only 1 line per slice (`Slice complete: <Name> (<SHA>)`).

#### 4. review (Subagent)
- Runs in a child subagent (`general`) immediately after build with `humanize` enforced.
- Combines test verification (seams, edge cases, green suite) and code review (quality, performance, security).
- Loops with build autonomously on findings. Hard cap of 4 iterations.
- Debug spiral circuit breaker: halt immediately and report if 3 consecutive iterations fail on identical failure seam.

#### 5. launch (Subagent)
- Runs in a child subagent (`general`) once review passes with 0 blockers.
- Verifies tests and git status, pushes branch, manages PR via `.pr_description.md` (UTF-8).
- Enforces Portability Test on PR notes (zero generic boilerplate bullets).
- Reports only the final PR link to the main thread.

### YOLO Autonomous Lifecycle

Triggered when user invokes `yolo` or `$yolo`.
Unattended execution from initial prompt straight to PR:
- Automatically selects recommended choices with zero questions.
- Auto-approves spec and vertical slices DAG.
- Sequentially executes build slices via subagents.
- Loops review autonomously up to 4 iterations.
- Publishes PR via launch subagent.
- Halts only on unrecoverable blockers (4 review iterations exceeded, git push failure, fatal test failure).

### Standalone Shaping Skills

- **prototype:** Reach for this when a state machine, edge case, or UI layout question cannot be settled by talking. Emits self-contained HTML harnesses (logic/state demos with pure modules, live inspectors, and walkthrough tabs) or structural UI variations on throwaway `prototype/<name>` branches. Never merges prototype code into default branches; extracts the settlement directly into `scout` or `spec`.

## Core Engineering Principles (Karpathy Guidelines)

1. **Think Before Coding:** Never assume or hide confusion. Surface trade-offs in `scout` before writing code.
2. **Simplicity First:** Minimum code that solves the problem. No speculative abstractions, no unrequested configurability.
3. **Surgical Changes:** Touch only what you must. No drive-by refactoring of unrelated code. Clean up your own mess.
4. **Goal-Driven Execution:** Transform tasks into verifiable criteria. Test first and loop autonomously until verified.

## Rules

### 1. Main Thread Cleanliness
- The primary thread is strictly an interactive orchestrator.
- Heavy investigation, planning, implementation, review, and PR publishing run in child subagents.

### 2. Branching & Worktree
- Every task belongs to one working branch.
- Use semantic kebab-case branch names (`feat/*`, `fix/*`, `chore/*`, `refactor/*`, `test/*`, `docs/*`).
- Never prefix branches with `t3/*` or tool prefixes. Never work on default branches.
- Stay on the branch until the task is complete.

### 3. Commits & Verification
- Atomic commits per slice. Zero emojis, zero em dashes (`—`) or en dashes (`–`).
- Verify changes with real tests or builds. Never claim a check passed without running it.

### 4. PR Lifecycle & PowerShell Safety
- Write PR descriptions to `.pr_description.md` (UTF-8) before calling `gh pr create` or `gh pr edit`.
- Format: `## Overview`, `## Key Changes`, `## Verification`, `## Notes`.
- Delete `.pr_description.md` immediately after PR creation or update.

### 5. Process & Port Safety
- 9router runs on port 20128 (`node`). Never terminate port 20128 or its process.
- Never run blanket process kills (`Stop-Process -Name node`, `pkill node`). Kill only specific hung PIDs.

### 6. UI & Design System
- For projects with user interfaces: strictly adhere to `DESIGN.md` (dark charcoal `#08090b` canvas, `#121316` cards, solid matte surfaces, tabular numbers, zero vanity fluff). Non-UI, CLI, backend, or config projects are exempt.
```

### 3. Scaffold DESIGN.md (UI Projects Only)
- For projects with user interfaces, ensure `DESIGN.md` exists at repository root.
- Copy contents from `reference/DESIGN.md` into `DESIGN.md` at root if missing or out of date.
- For non-UI projects (CLI, backend, configs), skip `DESIGN.md` scaffolding.

### 4. Verification
- Confirm agent instruction file exists and matches directives.
- Confirm `DESIGN.md` exists if project includes a user interface.
