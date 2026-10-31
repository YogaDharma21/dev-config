---
name: process-safety
description: "Rules and patterns for safe process termination, port conflict handling, and protecting local AI infrastructure on port 20128."
---

# Process Safety

Guidelines and safe patterns for terminating hung tasks, handling port conflicts, and managing background services.

## Critical Protected Infrastructure

- **9router Proxy:** Runs on port 20128 under `node` (`node.exe`). This powers the LLM provider proxy.
- Terminating this process or port kills the agent session immediately with `ECONNREFUSED`.

## Strict Prohibitions

1. **Never kill processes by generic executable name:**
   - Prohibited: `Stop-Process -Name node`, `Stop-Process -Name pnpm`, `Stop-Process -Name bun`, `Stop-Process -Name python`.
   - Prohibited: `taskkill /IM node.exe`, `killall node`, `pkill node`.
2. **Never terminate or free port 20128:**
   - Prohibited: `npx kill-port 20128`, `fuser -k 20128/tcp`, or killing PIDs bound to port 20128.
3. **Never run blanket port killers without inspecting the PID:**
   - Always verify what process owns a port before killing it.

## Safe Process Management Patterns

### 1. Terminate a Specific Process by PID
Always target the exact process ID of the command you ran:
```powershell
Stop-Process -Id <PID> -Force
```

### 2. Identify and Free Application Ports (e.g. 3000, 5173, 8080)
Before freeing a port, verify it is not port 20128 and inspect the owning process:
```powershell
Get-NetTCPConnection -LocalPort <Port> -ErrorAction SilentlyContinue | Select-Object LocalPort, OwningProcess, State
```
If the port belongs to an expected dev server (and not 20128), kill only that specific PID:
```powershell
Stop-Process -Id <PID> -Force
```
