---
name: build
description: "Implement vertical slices sequentially via subagents with atomic commits and quiet main-thread reporting."
---

# Build

Implement task slices from the approved DAG using focused subagents. The primary thread coordinates quietly and never prints noisy command outputs, compilation logs, or test traces.

## Core Rules

1. **Subagent isolation:** Every slice is implemented in a fresh child subagent (`subagent` tool with `agent: "general"`).
2. **Concise main thread reporting:** Never dump full test outputs, diffs, or build logs into the main thread. Log a concise 2-3 line summary when each slice finishes (slice name, commit SHA, modified files, verification status).
3. **Work the frontier:** Implement one unblocked slice at a time. Complete, verify, and commit before taking the next.
4. **Minimal implementation:** Write only the code and tests needed for the slice. No speculative scaffolding or unrequested abstractions.
5. **Atomic commits:** Each slice produces exactly one atomic commit:
   `git commit -m "<type>(<scope>): <what this slice enables>"`
   Zero emojis, zero em dashes.
6. **Process safety:** Every subagent brief must enforce runtime safety: never run blanket process kills (`Stop-Process -Name node`, `pkill node`). Kill only specific hung PIDs.
7. **Semantic branch:** Stay on the active semantic kebab-case branch (`feat/*`, `fix/*`, `chore/*`, `refactor/*`, `test/*`, `docs/*`).

## Orchestrator Loop

1. Select the next unblocked slice from the DAG.
2. Dispatch a `general` subagent with:
   - Enforce `humanize` style: minimal words, zero fluff, zero emojis, zero em dashes.
   - Slice goal, acceptance criteria, and target files.
   - Verification command to run.
   - Atomic commit command.
   - Process safety rules.
   - Instruction to return ONLY a 3-line summary: modified files, verification status, commit SHA + message.
3. Subagent executes changes, runs tests, commits, and returns summary.
4. Orchestrator logs a concise summary in the main thread:
   `Slice complete: <Slice Name> (<Commit SHA>)`
   `Modified: <files>` | `Verification: <status>`
5. Repeat until all slices in the DAG are complete.
6. When all slices are done, transition immediately to `review`.
