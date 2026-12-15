---
name: scout
description: "Interview the user to lock destination, domain concepts, and key decisions before planning."
---

# Scout

Scout establishes shared understanding between user and agent before any plan is drafted or work begins. It is mandatory for all Code tasks and optional for General (non-code) tasks that are ambiguous or multi-step.

## Core Principles

1. **Inspect before asking:** For Code tasks, read relevant files, dependencies, and git history first; never ask what the codebase already answers. For General tasks, gather any local context or references first and skip repo/git checks when none apply.
2. **Host-native interview:** Use the active host's structured question tool when available (for example `ask_question` with `is_multi_select: true`, maximum 5 options, `(Recommended)` on the top choice, and no manual 'Custom' or 'Other' option). In hosts without a question modal (such as CLI environments), present 1-3 concise numbered questions with multi-choice options inline.
3. **Focused rounds:** Ask 1-3 high-signal questions per turn. Avoid question walls and decision fatigue.
4. **Decide, don't build:** Lock the destination and key decisions. Do not write production code or draft full plans here.
5. **Host-native discovery:** For deep codebase tracing or broad research during scouting, dispatch the host's read-only/research subagent (when available) to keep the main thread clean.

## Interview Process

1. **Inspect context:**
   - Code tasks: scan relevant files, interfaces, and git state.
   - General tasks: clarify domain, audience, format, and success criteria.
   - Formulate specific, non-obvious questions on intent, boundary conditions, and trade-offs.

2. **Conduct the interview:**
   - Probe requirements, constraints, and scope boundaries until ambiguity is resolved.

3. **Lock destination & decisions:**
   - Lead with an interactive HTML visual via the active host's HTML renderer when supported (falling back to a compact Markdown table or 3-6 node Mermaid flow in text-only hosts; never ASCII boxes), then state concisely:
     - **Destination:** 1-2 sentences on what done looks like.
     - **Decisions Made:** Key choices, domain terms, and trade-offs settled.
     - **Constraints & Out of Scope:** Clear boundaries for this task.

4. **Handoff:**
   - Transition to `spec` (Code Slice DAG for repo work, or General Plan for non-code work).
