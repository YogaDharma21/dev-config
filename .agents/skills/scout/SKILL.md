---
name: scout
description: "Map ambiguous, multi-session initiatives into a shared decision graph before writing code. Clears the fog of war one decision ticket at a time."
---

# Scout

When an initiative is too large or ambiguous for a single session, chart the path as a decision map. Resolve open decisions before jumping to implementation.

## Core Principles

- **Adversarial Sanity Check (Question Zero):** Before mapping tickets or drilling into architecture, question whether the initiative should exist at all. If the idea is stupid, over-engineered, or solves a non-problem, push back immediately, tell the user it is a bad idea, and recommend killing it before wasting time on tickets.
- **Grill the user (Matt Pocock Grill pattern):** Deeply inspect context and codebase first, then grill the user on architectural tradeoffs, state boundaries, what to build, and what to cut.
- **Adaptive Question Count (No artificial limit):** Ask as many high-signal questions as needed to eliminate all ambiguity before writing code. Typically 3-6 questions (can be 6-8+ for complex initiatives with multiple subsystems). Never ask superficial or filler questions.
- **Multi-select & Personal Custom Answers:**
  - Always configure questions with `multiple: true` when choices can be combined.
  - Prefix option labels with explicit numbers (e.g. `1. Client Router & UI`, `2. Full Proxy + UI`).
  - When the user selects "Type your own answer" and writes freeform feedback (e.g. "I like 1 and 2 but adjust X"), cross-reference the numbered options and faithfully incorporate both presets along with their custom adjustments.
- **Grill Depth Domains:**
  1. **Core Scope & Features:** Must-have features vs cuts.
  2. **Architecture & Seams:** Tech stack, state management, persistence, client vs server boundaries.
  3. **Edge Cases & Failure Modes:** Fallbacks, offline handling, error states.
  4. **Out of Scope (YAGNI):** What is explicitly deferred or excluded.
- **Decide, don't build:** Resolve decisions, surface constraints, and eliminate ambiguity. Hand off to `spec` only once the user confirms choices.
- **Mandatory User Gate:** Never proceed to `spec`, `slice`, or `build` in the same turn as `scout`. Present the open questions or decisions, stop the turn, and wait for the user to answer.
- **Fog of war:** Only chart tickets you can phrase sharply right now. Leave unclear future work in the un-specified fog; refine it as early decisions resolve.
- **Reference by name:** Refer to tickets by descriptive titles, not raw issue numbers.

## Map Structure

Maintain a concise map in conversation or at `.scratch/<initiative>/map.md`:

```markdown
## Destination
[One or two lines defining what done looks like.]

## Notes
[Constraints, key assumptions, relevant skills.]

## Decisions Made
- [Decision Title](link): [One-line summary of outcome.]

## Frontier (Next Open Decisions)
- [Ticket Title](link): [Core question to resolve.]

## Not Yet Specified (Fog)
[Suspected upcoming areas that depend on unresolved decisions.]

## Out of Scope
[Work consciously excluded from this effort.]
```

## Decision Ticket Types

- **Research:** Check third-party documentation, libraries, or external systems for facts.
- **Prototype:** Build a throwaway spike to evaluate an interface or state machine.
- **Discussion:** Clarify domain models, tradeoffs, or user preferences directly with the user.
- **Task:** Perform prerequisite operational work (provisioning, environment setup) needed to answer a question.

## Process

1. Establish or read the map artifact.
2. Identify the next unblocked ticket on the frontier.
3. Work the ticket to a concrete decision. For deep code search or external research, delegate to an `explore` subagent to keep the primary thread clean.
4. Record the decision on the map.
5. Graduate newly specifiable items out of the fog into frontier tickets.
6. Grill the user on remaining open decisions (using the `question` tool or concise bullet questions).
7. Conclude turn and await user response. Advance to `spec` only on the next turn after the user answers.
