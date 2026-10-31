---
name: build
description: "Incrementally implement tasks from the frontier DAG using test-first verification and atomic commits."
---

# Build

Implement the task graph incrementally using the Matt Pocock `implement-spec` subagent pattern. The primary thread acts strictly as an **Orchestrator**, maintaining a clean conversation state while delegating slice implementation to focused subagents.

## Core Rules

1. **Clean thread orchestration:** The main thread coordinates; it never runs repetitive build/lint/test trial-and-error loops directly. Implementation of each slice belongs to a child subagent (`subagent` tool with `agent: "general"`).
2. **Work the frontier:** Select one open, unblocked slice from the task graph at a time.
3. **Never batch-deliver:** Complete, verify, and atomically commit one slice before starting the next.
4. **Isolated execution:** Each subagent operates on a single slice: writes minimal tests, implements minimal code, runs checks, and creates an atomic commit.
5. **Process safety:** Every subagent brief must inherit the runtime invariant: never kill generic process names (`node`, `pnpm`), never touch port 20128 (9router), target only specific PIDs.
6. **Semantic branch names:** Stay on the active semantic kebab-case branch (`feat/*`, `fix/*`, `chore/*`, `refactor/*`, `docs/*`, `test/*`).
7. **Clean seams:** Keep changes localized to planned module seams. Do not refactor unrelated code.

## Step-by-Step Flow (Orchestrator Loop)

1. Review active spec and open task slices from conversation context.
2. Pick the next unblocked slice on the frontier.
3. Announce the active slice in one line:
   `Starting slice: <Slice Name>`
4. Dispatch the slice to a subagent using the `subagent` tool:
   - `agent`: `"general"`
   - `description`: 3-5 word concise task title (e.g. `Implement task duration utils`)
   - `prompt`: Self-contained brief containing:
     - Target slice requirements and acceptance criteria.
     - Files to inspect and modify.
     - Test seam and verification command to run.
     - Atomic commit instruction:
       ```bash
       git add <modified-files>
       git commit -m "<type>(<scope>): <what this slice enables>"
       ```
       Zero emojis, zero em dashes.
     - Process safety rule: never run `Stop-Process -Name node` or touch port 20128; kill only specific PIDs if a command hangs.
     - Output contract: return ONLY a concise 3-line summary: files modified, verification status, commit SHA and message.
5. Receive the subagent's completion summary.
6. Verify the commit on the branch (`git log -n 1 --oneline`).
7. Report completion to the user in 1-2 lines:
   `Slice complete: <Slice Name> (<Commit SHA>)`
8. If unblocked slices remain on the frontier, repeat from step 2.
9. When all slices are complete, invoke `review` to inspect the full branch before merge.
