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
5. **Always allow custom answers:** Always support typing personal thoughts. Provide a clear option for custom input (e.g. `Custom / specify personal thoughts`) so the user is never blocked from typing their own answer if the UI restricts freeform text.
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
     - `options`: Curated choices (maximum 5 items) with `(Recommended)` on the top choice, and an explicit option for personal input (e.g., `Custom (specify own answer)`).
     - `is_multi_select`: `true` to ensure the user can select multiple options and is never locked to single-choice.
   - Continue interviewing until all ambiguity, edge cases, and scope boundaries are resolved.

3. **Lock destination & decisions:**
   - Synthesize agreed points in the main thread:
     - **Destination:** 1-2 sentences on what done looks like.
     - **Decisions Made:** Key choices, domain terms, and trade-offs settled.
     - **Constraints & Out of Scope:** Clear boundaries for this task.

4. **Handoff:**
   - Transition immediately to `spec` (executed in a subagent).
