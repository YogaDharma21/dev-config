---
name: scout
description: "Interview the user to lock destination, domain concepts, and architectural decisions before planning. Inspired by grill-with-docs and wayfinder."
---

# Scout

Scout is the mandatory entry point for every task (features, bug fixes, refactors, and chores). It establishes shared understanding between user and agent before any spec is drafted or code is written.

## Core Principles

1. **Read before asking:** Inspect the codebase first. Never ask the user questions that existing code or configuration can answer directly.
2. **Interactive interview:** Use the `question` tool to probe requirements, constraints, trade-offs, and edge cases.
3. **Structured choices:** Provide clear multiple-choice options with descriptions. Place the recommended option first appended with `(Recommended)`. The user can select choices or type their own answer.
4. **Focused rounds:** Ask 1-3 high-signal questions per turn. Avoid question walls and decision fatigue.
5. **Decide, don't build:** Lock the destination and key decisions. Do not write production code or create full task DAGs here.
6. **Subagent exploration:** For deep codebase tracing or external documentation research during scouting, dispatch an `explore` subagent to keep the main thread clean.

## Interview Process

1. **Inspect context:**
   - Scan relevant files, dependencies, and git history in the workspace.
   - Formulate specific, non-obvious questions on user intent, boundary conditions, and trade-offs.

2. **Conduct the interview (`question` tool):**
   - Call the `question` tool with:
     - `header`: Concise topic tag (max 30 characters).
     - `question`: Precise question providing necessary technical context.
     - `options`: Curated choices with `label` and `description`.
     - `(Recommended)` appended to the first option's label.
     - `multiple`: `true` if multiple selections apply, `false` otherwise.
   - Continue interviewing until all ambiguity, edge cases, and scope boundaries are resolved.

3. **Lock destination & decisions:**
   - Synthesize agreed points in the main thread:
     - **Destination:** 1-2 sentences on what done looks like.
     - **Decisions Made:** Key choices, domain terms, and trade-offs settled.
     - **Constraints & Out of Scope:** Clear boundaries for this task.

4. **Handoff:**
   - Transition immediately to `spec` (executed in a subagent).
