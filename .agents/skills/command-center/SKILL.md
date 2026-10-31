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
- **Action:** Proceed directly without dispatching additional skills.

## Execution

1. State the detected task stage in one line.
2. If a lifecycle skill is required, call the chosen skill using the Skill tool.
3. Call skill tool with ID `humanize` immediately after `command-center`.
4. Proceed with the invoked skill's workflow.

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
