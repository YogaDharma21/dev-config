---
name: build
description: "Implement vertical slices sequentially via subagents with atomic commits and quiet main-thread reporting."
---

# Build

Implement task slices from the approved DAG using focused subagents. The primary thread coordinates quietly and never prints noisy command outputs, compilation logs, or test traces.

## Core Rules

1. **Subagent isolation:** Implement each slice in a fresh child subagent using the active host's native delegation tool such as `invoke_subagent`, `delegate_task`, `spawn_agent`, or `Agent`; run directly only if the host lacks subagents.
2. **Concise main thread reporting:** Never dump full test outputs, diffs, or build logs into the main thread. Log a concise 2-3 line summary when each slice finishes covering slice name, commit SHA, modified files, and verification status.
3. **Work the frontier:** Implement unblocked slices one at a time, or dispatch disjoint unblocked slices touching separate files and seams in one parallel wave when safe. Verify and commit each slice atomically before starting dependent slices. Combine tightly coupled edits on the same seam instead of spawning tiny serial subagents.
4. **Speed with quality guard:** Run the fastest verification that proves the slice works:
   - Scope compile, unit tests, and formatter checks strictly to touched files/modules.
   - Never pass `--rerun-tasks`, `--no-daemon`, or run repo-wide `check` / full lint suites per slice unless a shared core seam requires it or the daemon is broken.
   - Slow down and widen checks only when speed risks missed regressions on shared state, navigation, DB/migrations, concurrency, or public API contracts.
5. **Minimal implementation and fresh proof:** Write only the code and tests needed for the slice. Never claim a slice passes from memory; each subagent must run its targeted verification command after its final edit and observe fresh passing output before committing.
6. **Atomic commits:** Each slice produces exactly one atomic commit:
   `git commit -m "<type>(<scope>): <what this slice enables>"`
   Enforce `humanize` on commit messages and prose: zero parentheses in prose, zero emojis, zero em/en dashes.
7. **Process & hang safety:** Every subagent brief must enforce runtime safety:
   - Never run blanket process kills such as `Stop-Process -Name node` or `pkill node`. Kill only specific hung PIDs.
   - Bound every build/test command: if silent or stalled past 5-10 min with no progress, inspect running processes/locks, kill only the hung PID, recover lock or narrow scope, or halt and report.
8. **Semantic branch:** Stay on the active semantic kebab-case branch: `feat/*`, `fix/*`, `chore/*`, `refactor/*`, `test/*`, or `docs/*`.

## Orchestrator Loop

1. Select the next unblocked slice from the DAG.
2. Dispatch a child subagent via the host's delegation tool with:
   - Enforce full `humanize` rules: zero parentheses in prose, zero emojis, zero em/en dashes, minimal words, zero fluff.
   - Slice goal, acceptance criteria, and target files.
   - Targeted verification command scoped to changed files/modules, avoiding `--rerun-tasks` or full-repo suites unless required.
   - Atomic commit command.
   - Process and hang safety rules: 5-10 min stall guard, kill only specific hung PID.
   - Instruction to return ONLY a 3-line summary: modified files, verification status, commit SHA + message.
3. Subagent executes changes, runs tests, commits, and returns summary.
4. Orchestrator logs a concise summary in the main thread:
   `Slice complete: <Slice Name> - <Commit SHA>`
   `Modified: <files>` | `Verification: <status>`
5. Repeat until all slices in the DAG are complete.
6. When all slices are done, transition immediately to `review`.
