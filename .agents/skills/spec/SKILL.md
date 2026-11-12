---
name: spec
description: "Combine technical specification and vertical slice DAG planning. Runs in a subagent, refines with user feedback, and hands off to build."
---

# Spec (Spec & Slices)

Synthesize agreed requirements from `scout` into a lean technical specification and an actionable DAG of vertical task slices.

## Execution Model

The orchestrator delegates the creation and refinement of the spec and slice DAG to a child subagent (`subagent` tool with `agent: "general"`). The primary thread only displays the resulting plan and collects user feedback.

## Process

1. **Dispatch subagent:**
   - The orchestrator dispatches a `general` subagent with:
     - Enforce `humanize` style: minimal words, zero fluff, zero emojis, zero em dashes.
     - The settled destination, decisions, and constraints from `scout`.
     - Relevant file paths and interfaces in the repository.
     - Instruction to produce:
       1. **Lean Technical Specification:** Problem statement, proposed solution, seams & interfaces, testing strategy, and out of scope.
       2. **Vertical Slice DAG:** Ordered tracer bullets with explicit dependencies.

2. **Subagent output format:**
   The subagent returns a consolidated document:

   ```markdown
   # Spec & Slices: [Task / Feature Name]

   ## 1. Technical Specification
   - **Problem:** [1-2 sentences on current state and requirement.]
   - **Solution & Seams:** [Module seams, data flow, interface contracts.]
   - **Verification Seam:** [Where and how external behavior is asserted.]
   - **Out of Scope:** [Explicit exclusions.]

   ## 2. Vertical Slices DAG
   - **Slice 1: [Title]**
     - Blocked By: None
     - Delivers: [Verifiable end-to-end behavior enabled by this slice.]
     - Verification: [Test command or check.]
   - **Slice 2: [Title]**
     - Blocked By: Slice 1
     - Delivers: [...]
     - Verification: [...]
   ```

3. **User confirmation & refinement:**
   - The orchestrator presents the drafted spec and slice DAG in the main thread.
   - The orchestrator asks the user if any changes or refinements are needed (using the `ask_question` tool with `is_multi_select: true`, capped at 5 options, or a concise prompt).
   - Always allow the user to select multiple items or provide custom thoughts.
   - If user requests changes, dispatch the subagent to update the spec and slices.
   - Repeat until the user approves the plan.

4. **Handoff:**
   - Once approved, transition directly to `build`.
