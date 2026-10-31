---
name: slice
description: "Slice a technical spec into an incremental task DAG of vertical tracer bullets with explicit dependency blockers."
---

# Slice

Break a technical specification into an ordered set of tracer-bullet tasks. Each slice cuts a narrow path through every required layer (schema, logic, interface, verification) and declares its blocking dependencies.

## Slicing Principles

- **Vertical over horizontal:** Do not slice by layer (e.g. "write all schemas first"). Deliver a complete, verifiable path from input to output in each slice.
- **Tracer bullets:** Every completed slice must be verifiable on its own.
- **Single-session sizing:** Size each slice to fit comfortably within one focused iteration.
- **Prefactoring first:** If structural adjustments make changes easier, make prefactoring the first slice in the sequence.
- **Explicit blockers:** Declare the exact tickets that must complete before a slice can start. A slice with zero blockers belongs to the initial frontier.

## Task Format

Each task carries:
- **Title:** Short, action-oriented name.
- **Blocked By:** Identifiers or titles of required predecessor tasks.
- **What it Delivers:** Verifiable end-to-end behavior enabled by this slice.
- **Verification Plan:** How the slice will be validated.

## Process

1. Read the approved specification.
2. Draft the slices in dependency order (blockers first).
3. Present the proposed task list directly in the conversation:
   - Check granularity (too coarse or too fine).
   - Confirm dependency edges reflect genuine technical gates.
   - Do not create GitHub issues or local markdown files. Keep the plan lean and in-session.
4. **Confirm with user (Mandatory Gate):** Stop turn immediately. Do not call `build` in the same turn. Await explicit user confirmation of the slice DAG.
5. **Feedback & Revision Loop:**
   - **Slice Adjustments (Stay in `slice`):** If user requests adding, removing, merging, or reordering slices, update the slice DAG in-place. Present the revised DAG and wait for confirmation.
   - **Architectural Scope Changes (Backtrack to `spec`):** If slice feedback changes interface contracts, data models, or core integration seams, route back to `spec`.
6. Once confirmed by the user in a subsequent turn, hand off to `build` on the first unblocked slice.
