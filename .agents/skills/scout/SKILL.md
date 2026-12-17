---
name: scout
description: "Interview the user to lock destination, domain concepts, and key decisions before planning."
---

# Scout

Scout establishes shared understanding between user and agent before any plan is drafted or work begins. It is mandatory for all Code tasks and optional for ambiguous or multi-step General tasks. Enforce `humanize` across every question, option label, and summary: zero parentheses in prose, zero emojis, zero em/en dashes.

## Core Principles

1. **Inspect in a subagent first:** For Code tasks, dispatch a read-only research subagent to inspect relevant files, interfaces, and git history; never dump raw search results into the main thread and never ask what the codebase already answers. For General tasks, gather local context or references first and skip repo checks when none apply.
2. **Host-native interview:** Use the active host's structured question tool when available, such as `ask_question` with `is_multi_select: true`, maximum 5 options, no manual Custom or Other option, and the top option marked as recommended per the tool schema. In hosts without a question modal, such as CLI environments, present 1-3 concise numbered questions with multi-choice options inline without parentheses.
3. **Focused rounds:** Ask 1-3 high-signal questions per turn. Avoid question walls and decision fatigue.
4. **Decide, don't build:** Lock the destination and key decisions. Do not write production code or draft full plans here.
5. **Scale-adaptive handoff and state:**
   - **Quick Flow:** When a Code task is small, clear, and confined to 1-2 files on one seam, skip `spec` and transition directly to `build`.
   - **Multi-session state:** For multi-slice or multi-day tasks, persist settled destination, decisions, and scope boundaries to `.agents/state.md` so fresh threads retain context.

## Interview Process

1. **Inspect context:**
   - Code tasks: scan relevant files, interfaces, and git state via subagent; use `map` first when onboarding an unfamiliar repo.
   - Greenfield features: probe real user demand and the narrowest useful slice alongside technical trade-offs.
   - General tasks: clarify domain, audience, format, and success criteria.
   - Formulate specific, non-obvious questions on intent, boundary conditions, and trade-offs.

2. **Conduct the interview:**
   - Probe requirements, constraints, and scope boundaries until ambiguity is resolved.

3. **Lock destination & decisions:**
   - Lead with an interactive HTML visual via the active host's HTML renderer when supported, or fall back to a compact Markdown table or 3-6 node Mermaid flow in text-only hosts; never use ASCII boxes. Then state concisely:
     - **Destination:** 1-2 sentences on what done looks like.
     - **Decisions Made:** Key choices, domain terms, and trade-offs settled.
     - **Constraints & Out of Scope:** Clear boundaries for this task.

4. **Handoff:**
   - Small clear single-seam fixes: transition directly to `build`.
   - Multi-slice Code or structured General work: transition to `spec`.
