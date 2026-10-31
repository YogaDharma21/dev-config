---
name: command-center
description: "Central router for the development workflow. Analyzes user intent, repo state, and task progress to dispatch the right skill automatically."
---

# Command Center

Inspect the current request, codebase state, and active task frontier to select and dispatch the appropriate skill.

## Routing Logic

Assess the environment and current conversation in this order:

### 1. Setup & Config
- **Trigger:** Repo not configured for skills, or user asks to initialize/setup.
- **Action:** Dispatch `setup-yoga-skills`.

### 2. Diagnosis & Bugs
- **Trigger:** User reports a bug, broken test, error log, or regression.
- **Action:** Dispatch `debug`.

### 3. Understand (Planning & Scope)
- **Large/ambiguous initiative without a clear path:** Dispatch `scout` to map decisions.
- **Concrete idea or feature discussed, but lacks technical specification:** Dispatch `spec`.
- **Spec exists, but work is not split into actionable tasks:** Dispatch `slice`.

### 4. Build, Test, Review (Incremental Loop)
- **Unfinished task slices available in the frontier:** Dispatch `build`.
- **Standalone request to add or verify test coverage:** Dispatch `test`.
- **Code modified and awaiting quality/security check before merge:** Dispatch `review`.

### 5. Launch
- **All slices implemented, verified, and reviewed on the branch:** Dispatch `launch`.

### 6. Session Continuity
- **User wrapping up, switching machines, or handing over context:** Dispatch `checkpoint`.

### 7. Direct / General Work
- **Trigger:** Simple question, direct ad-hoc instruction, or general query not requiring a lifecycle stage.
- **Action:** Proceed directly without dispatching a lifecycle skill (humanize remains active per core directives).

## Canonical Lifecycle Flows

The development workflow progresses through defined lifecycle steps:
- **Feature flow:** `scout` -> `spec` -> `slice` -> `build` -> `review` -> `launch`
- **Fix flow:** `debug` -> `build` -> `review` -> `launch`
- **Setup flow:** `setup-yoga-skills`
- **Direct flow:** `direct` (ad-hoc question or command)

## Execution

1. State the detected task stage, dispatched skill, and flow position in two concise lines:
   `Stage: <Stage>. Dispatched: <skill-name>` (or `Stage: Direct execution` if only an informational question)
   `Flow: Previous: <prev-step> | Current: <current-step> | Next: <next-step>`
2. Enforce strict flow with user confirmation gates:
   - For features: `scout` -> `spec` -> `slice` -> `build` -> `review` -> `launch`.
   - Never chain planning into `build` in the same turn.
   - `scout` gate: Grill user on scope, trade-offs, and ambiguities (use `question` tool with `multiple: true` so user can select multiple options and type custom answers). End turn and wait for user reply.
   - `spec` gate: Present technical specification. End turn and wait for user approval.
   - `slice` gate: Present task slice DAG. End turn and wait for user approval.
   - **Feedback handling:**
     - In-place adjustments: If user asks for changes to spec or slice, revise the document in-place and re-present for approval. Do not advance until approved.
     - Backtracking: If user feedback invalidates architecture, backtrack to `spec`. If it changes core product goals, backtrack to `scout`.
   - `build` gate: Only start once slices are approved. Delegate slices via `subagent`.
   - All PR creations must dispatch `launch` (which executes `pr-body`). Never execute raw `gh pr create` directly.
3. Call the dispatched skill using the `skill` tool so it registers and loads into context.
4. Proceed with the invoked skill's workflow.

## Thread Cleanliness and Sub-Agent Delegation

Follow the Matt Pocock `implement-spec` orchestrator pattern:
- The primary thread is strictly an **Orchestrator**.
- Never pollute the primary thread with verbose build/test trial-and-error, repetitive package installs, or noisy command output.
- Delegate implementation work (task slices in `build`, deep investigation in `debug`, or broad codebase searches in `scout`) to child sessions using the `subagent` tool.
- Subagents execute isolated work, run tests, make atomic commits, and return a concise summary to the orchestrator.
- The orchestrator verifies the result, updates the frontier, and reports progress to the user in 1-2 minimal lines.

## Runtime Invariants

### Process and Port Protection
Local AI infrastructure runs on this machine (9router proxy on port 20128, process: `node`). Terminating it kills the AI session immediately.

1. **Never kill processes by generic executable name:**
   - Prohibited: `Stop-Process -Name node`, `Stop-Process -Name pnpm`, `Stop-Process -Name bun`, `Stop-Process -Name python`.
   - Prohibited: `taskkill /IM node.exe`, `killall node`, `pkill node`.
2. **Never terminate or free port 20128:**
   - Prohibited: `kill-port 20128`, `fuser -k 20128/tcp`, or killing PIDs bound to port 20128.
3. **Safe process cleanup:**
   - When a specific command hangs or times out, identify and terminate ONLY that specific spawned Process ID:
     `Stop-Process -Id <SpecificPID> -Force`
   - Never use blanket wildcards or name-based process termination.
