---
name: spec
description: "Combine technical specification and vertical slice DAG planning or structured General plans. Runs in a subagent, refines with user feedback, and hands off."
---

# Spec

Synthesize settled decisions from `scout` into either a lean technical specification and vertical slice DAG for Code tasks, or a structured action and decision plan for General tasks.

## Execution Model

The orchestrator delegates spec drafting and refinement to a child subagent using the active host's native delegation tool such as `invoke_subagent`, `delegate_task`, `spawn_agent`, or `Agent`; run directly only if the host lacks subagents. The primary thread displays the plan, renders the interactive visual, and collects user feedback.

## Process

1. **Dispatch subagent:**
   - Enforce full `humanize` rules across all spec prose and deliverables: zero parentheses in prose, zero emojis, zero em/en dashes, zero ASCII diagrams, minimal words, zero fluff.
   - Pass settled destination, decisions, constraints, and relevant context/files from `scout`.
   - For multi-slice or high-risk epics, save sharded slice context and `.agents/state.md` so each `build` subagent loads only its active slice instead of a monolithic plan.
   - When touching auth, migrations, concurrency, or shared UI state, run a brief multi-perspective risk check across architecture, security, and UX edge cases inside the spec subagent.
   - Specify task lane:
     - **Code Mode:** Produce an interactive HTML visual overview or structured data for the host's HTML renderer, a lean technical specification covering problem, seams, risk-scoped verification, and out of scope, and a right-sized vertical slice DAG with targeted verification commands.
     - **General Mode:** Produce an interactive HTML visual overview such as a comparison, decision matrix, or phased plan, plus structured deliverables, criteria, and out of scope. Omit git branches, code slices, and test commands.

2. **Subagent output format:**

   - **Code Mode:**
     ```markdown
     # Spec & Slices: [Task / Feature Name]

     ## 1. Visual Overview
     [Interactive HTML via host HTML renderer when available; else Markdown table or 3-6 node Mermaid; never ASCII]

     ## 2. Technical Specification
     - **Problem:** [1-2 sentences on current state and requirement.]
     - **Solution & Seams:** [Module seams, data flow, interface contracts.]
     - **Verification Seam:** [Fast targeted check; note if high-risk seam requires broader run.]
     - **Out of Scope:** [Explicit exclusions.]

     ## 3. Vertical Slices DAG
     - **Slice 1: [Title]**
       - Blocked By: None
       - Delivers: [Verifiable end-to-end behavior enabled by this slice.]
       - Verification: [Targeted test/lint command.]
     ```

   - **General Mode:**
     ```markdown
     # Plan: [Topic / Goal]

     ## 1. Visual Overview
     [Interactive HTML via host HTML renderer when available; else Markdown table or 3-6 node Mermaid; never ASCII]

     ## 2. Plan & Criteria
     - **Goal:** [1-2 sentences on target outcome.]
     - **Deliverables / Steps:** [Ordered milestones with concrete outputs.]
     - **Trade-offs & Assumptions:** [Key choices made.]
     - **Out of Scope:** [Explicit exclusions.]
     ```

3. **User confirmation & refinement:**
   - Present the interactive HTML visual and plan summary in the main thread.
   - Ask for approval or changes using the host's multi-select question tool capped at 5 options or a concise inline prompt.
   - If changes are requested, dispatch the subagent to revise and repeat until approved.

4. **Handoff:**
   - **Code Mode:** Transition directly to `build`.
   - **General Mode:** Execute or deliver the final output directly using `humanize` and interactive HTML visuals.
