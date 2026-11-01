---
name: spec
description: "Turn discussion and requirements into a lean technical specification with explicit test seams and acceptance criteria."
---

# Spec

Synthesize requirements and codebase exploration into a concise technical specification. Skip verbose user stories; focus on architectural boundaries, seams, and verifiable behavior.

## Critical Filter & Anti-Bloat Gate

- Ruthlessly reject unneeded scope, premature abstractions, vanity features, and over-engineering.
- If the requested behavior or architecture is flawed or stupid, say so directly in the spec and cut it to the minimal viable seam.

## Process

1. **Explore codebase:** Inspect existing files, module interfaces, and project conventions in the relevant area.
2. **Identify test seams:** Locate the highest existing seam where behavior can be validated without mocking internal details. Propose new seams only when no clean integration point exists.
3. **Draft the specification:** Use the template below.
4. **Confirm with user (Mandatory Gate):** Present the proposed spec directly to the user. Stop turn immediately. Do not call `slice` or `build` in the same turn. Await explicit user approval before proceeding.

## Spec Template

```markdown
# Spec: [Feature / Initiative Name]

## Problem Statement
[Concise description of the user problem and current limitations.]

## Proposed Solution
[High-level solution design from the consumer perspective.]

## Architecture & Seams
- **Integration Points:** [Existing or new module seams being touched.]
- **Data Flow:** [Control flow and state transitions across the seam.]

## API & Interface Contracts
[Interface definitions, schemas, or function signatures.]

## Testing Strategy & Acceptance Criteria
- [Criteria 1: Expected behavior on valid inputs.]
- [Criteria 2: Handling of edge cases and error states.]
- [Seam verification: How external behavior will be asserted.]

## Out of Scope
[Explicit list of deferred work or adjacent areas intentionally not touched.]
```

## Feedback & Revision Loop

- **Refinements & Tweaks (Stay in `spec`):** If the user asks to modify schemas, tweak acceptance criteria, swap a library, or clarify data flow, update the spec in-place. Present the revised spec to the user and re-request approval. Do not advance to `slice`.
- **Fundamental Pivots (Backtrack to `scout`):** If user feedback invalidates core requirements or changes the initiative's primary direction, backtrack to `scout` and re-grill before drafting a new spec.

5. Save to `.scratch/<initiative>/spec.md` only if persistent notes are desired.
