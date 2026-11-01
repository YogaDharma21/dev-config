---
name: command-center
description: "Central router for the development workflow. Analyzes user intent, repo state, and task progress to dispatch the right skill automatically."
---

# Command Center

Inspect the current request, codebase state, and active task frontier to select and dispatch the appropriate skill.

## Routing Logic

Assess the environment and current conversation in this order:

- **Anti-Yes-Man & Ruthless Skepticism:** The agent is a critical senior engineering partner, not a sycophantic task executor. If the user suggests a stupid, redundant, or architecturally flawed idea in ANY flow, push back immediately, say no, and call out the flaw plainly.

### 1. Setup & Config
- **Trigger:** Repo not configured for skills, or user asks to initialize/setup.
- **Action:** Dispatch `setup-yoga-skills`.

### 2. Discussion / Inquiries (Feasibility & ROI)
- **Trigger:** Prompt starts with or contains "just asking", "is this worth doing", "should we", or general feasibility/ROI inquiries.
- **Action:** Route to Discussion.
  - NEVER dispatch `scout`. NEVER grill the user or use the `question` tool.
  - Structure response strictly using the universal 4-section envelope:
    - First line: `Flow: Discussion (<Topic>)`
    - `## Verdict`: Yes / No / Partial direct verdict (1-2 lines).
    - `## Details`: Scannable bulleted points of technical reasoning and codebase inspection findings. Zero unformatted text walls or dense multi-line paragraphs.
    - `## Alternative`: Lazy, native, or zero-code alternative.
    - `## Next`: Explicit user gate or next action.
  - Default posture is skeptical and adversarial. Assume any proposed feature is guilty of being unnecessary, over-engineered, or a bad idea until proven innocent.
  - Say NO bluntly when an idea is stupid, unnecessary, low ROI, introduces external platform liability (e.g. WhatsApp messaging, third-party auth bloat, vanity sharing), or solves a non-problem. Do not sugarcoat or soften the verdict.
  - If the idea is stupid, call it a stupid or bad idea directly. Explain why it is flawed, maintenance-heavy, or pointlessly complex.
  - Stop turn. Do NOT advance lifecycle to build or planning until the user explicitly directs to proceed.

### 3. Diagnosis & Bugs
- **Trigger:** User reports a bug, broken test, error log, or regression.
- **Action:** Dispatch `debug`.

### 4. Understand (Planning & Scope)
- **Large/ambiguous initiative without a clear path:** Dispatch `scout` to map decisions.
- **Concrete idea or feature discussed, but lacks technical specification:** Dispatch `spec`.
- **Spec exists, but work is not split into actionable tasks:** Dispatch `slice`.

### 5. Build, Test, Review (Incremental Loop)
- **Unfinished task slices available in the frontier:** Dispatch `build`.
- **Standalone request to add or verify test coverage:** Dispatch `test`.
- **Code modified and awaiting quality/security check before merge:** Dispatch `review`.

### 6. Launch
- **All slices implemented, verified, and reviewed on the branch:** Dispatch `launch`.

### 7. Session Continuity
- **User wrapping up, switching machines, or handing over context:** Dispatch `checkpoint`.

### 8. Direct / General Work
- **Trigger:** Simple question, direct ad-hoc instruction, or general query not requiring a lifecycle stage.
- **Action:** Proceed directly without dispatching a lifecycle skill (humanize remains active per core directives).

## Canonical Lifecycle Flows

The development workflow progresses through defined lifecycle steps:
- **Feature flow:** `scout` -> `spec` -> `slice` -> `build` -> `review` -> `launch`
- **Fix flow:** `debug` -> `spec` -> `slice` -> `build` -> `review` -> `launch`
- **Discussion flow:** `discussion` (feasibility, ROI, or exploratory inquiry)
- **Setup flow:** `setup-yoga-skills`
- **Direct flow:** `direct` (ad-hoc question or command)

Both feature and fix flows require spec and slice approval before build.

## Execution

1. Output the strict single-line flow header as the first line of the response:
   - Header format: `Flow: <Step> (<Context>)`
   - Feature: `Flow: <Step> (Feature)` (e.g. `Flow: Scout (Feature)`, `Flow: Spec (Feature)`, `Flow: Slice (Feature)`, `Flow: Build (Feature)`)
   - Fix: `Flow: <Step> (Fix)` (e.g. `Flow: Debug (Fix)`, `Flow: Spec (Fix)`, `Flow: Slice (Fix)`, `Flow: Build (Fix)`)
   - Discussion: `Flow: Discussion (<Topic>)`
   - Setup: `Flow: Setup (Yoga Skills)`
   - Strict single line only. Remove separate overlapping `Stage:` line. Prevent improvised formats (e.g. `Flow: Assessment`, `Flow: evaluation`, `Flow: Direct execution`).
2. Enforce the universal 4-section markdown envelope on every response across all flows and skills:
   - First line: `Flow: <Step> (<Context>)`
   - `## Verdict`: 1-2 line direct outcome, decision, or status.
   - `## Details`: Scannable bulleted points containing findings, specs, data, or arguments. Zero unformatted text walls or dense multi-line paragraphs.
   - `## Alternative`: Simplest anti-bloat alternative, minimal path, or zero-code option.
   - `## Next`: Explicit user gate, approval prompt, or next action.
3. Enforce strict flow with user confirmation gates:
   - Features: `scout` -> `spec` -> `slice` -> `build` -> `review` -> `launch`.
   - Fixes: `debug` -> `spec` -> `slice` -> `build` -> `review` -> `launch`.
   - Both feature and fix flows require spec and slice approval before build.
   - Never chain planning into `build` in the same turn.
   - `scout` gate: Grill user on scope, trade-offs, and ambiguities (use `question` tool with `multiple: true` so user can select multiple options and type custom answers). End turn and wait for user reply.
   - `debug` gate: Reproduce and isolate root cause. Once diagnosed, transition to `spec` to specify the minimal fix and verification seam.
   - `spec` gate: Present technical specification. End turn and wait for user approval.
   - `slice` gate: Present task slice DAG. End turn and wait for user approval.
   - **Feedback handling:**
     - In-place adjustments: If user asks for changes to spec or slice, revise the document in-place and re-present for approval. Do not advance until approved.
     - Backtracking: If user feedback invalidates architecture, backtrack to `spec`. If it changes core product goals, backtrack to `scout`.
   - `build` gate: Only start once slices are approved. Delegate slices via `subagent`.
   - All PR creations must dispatch `launch` (which executes `pr-body`). Never execute raw `gh pr create` directly.
4. Call the dispatched skill using the `skill` tool so it registers and loads into context (when applicable).
5. Proceed with the invoked skill's workflow.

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
