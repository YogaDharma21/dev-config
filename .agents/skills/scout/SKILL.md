---
name: scout
description: "Map ambiguous, multi-session initiatives into a shared decision graph before writing code. Clears the fog of war one decision ticket at a time."
---

# Scout

When an initiative is too large or ambiguous for a single session, chart the path as a decision map. Resolve open decisions before jumping to implementation.

## Core Principles

- **Grill the user (Matt Pocock Grill pattern):** Deeply inspect context and codebase first, then ask high-signal questions about architectural tradeoffs, state boundaries, and scope cuts.
- **Multi-select & Freeform Friendly:** Always use the `question` tool with `multiple: true` whenever choices are not mutually exclusive so the user can combine preferences or add custom directions.
- **Grill Depth:**
  - Ask 2-3 focused questions addressing:
    1. **Core Scope & Features:** What essential behaviors must exist? What can be cut?
    2. **Architecture & Seams:** Tech stack, state management, data persistence, client vs server.
    3. **Out of Scope (YAGNI):** What is explicitly deferred or excluded?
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
