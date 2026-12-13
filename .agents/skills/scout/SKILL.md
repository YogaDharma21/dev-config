---
name: scout
description: "Interview the user to lock destination, domain concepts, and architectural decisions before planning. Inspired by grill-with-docs and wayfinder."
---

# Scout

Scout is the mandatory entry point for every task (features, bug fixes, refactors, and chores). It establishes shared understanding between user and agent before any spec is drafted or code is written.

## Core Principles

1. **Read before asking:** Inspect the codebase first. Never ask the user questions that existing code or configuration can answer directly.
2. **Interactive interview:** Use the `ask_question` tool to probe requirements, constraints, trade-offs, and edge cases.
3. **Structured choices:** Provide clear multiple-choice options with descriptions (maximum 5 options). Place the recommended option first appended with `(Recommended)`.
4. **Always allow multi-selection:** Set `is_multi_select: true` so the user is never locked into single-select radio buttons and can choose multiple paths.
5. **No redundant custom option:** Do not add a manual 'Custom' or 'Other' option to the choices; the UI modal provides a default write-in input.
6. **Focused rounds:** Ask 1-3 high-signal questions per turn. Avoid question walls and decision fatigue.
7. **Decide, don't build:** Lock the destination and key decisions. Do not write production code or create full task DAGs here.
8. **Subagent exploration:** For deep codebase tracing or external documentation research during scouting, dispatch an `explore` subagent to keep the main thread clean.

## Interview Process

1. **Inspect context:**
   - Scan relevant files, dependencies, and git history in the workspace.
   - Formulate specific, non-obvious questions on user intent, boundary conditions, and trade-offs.

2. **Conduct the interview (`ask_question` tool):**
   - Call the `ask_question` tool with:
     - `question`: Precise question providing necessary technical context.
     - `options`: Curated choices (maximum 5 items) with `(Recommended)` on the top choice. Do not add manual 'Custom' or 'Other' options.
     - `is_multi_select`: `true` to ensure the user can select multiple options.
   - Continue interviewing until all ambiguity, edge cases, and scope boundaries are resolved.

3. **Lock destination & decisions:**
   - Synthesize agreed points in the main thread with a clean visual first (`html_preview` + `html_render`, small 3-6 node Mermaid diagram, or Markdown `Before | After` table; never ASCII boxes):
     - **Visual Flow:** Rendered HTML visual (`html_preview` + `html_render`) or compact diagram/table of the chosen design.
     - **Destination:** 1-2 sentences on what done looks like.
     - **Decisions Made:** Key choices, domain terms, and trade-offs settled.
     - **Constraints & Out of Scope:** Clear boundaries for this task.

4. **Handoff:**
   - Transition immediately to `spec` (executed in a subagent).
