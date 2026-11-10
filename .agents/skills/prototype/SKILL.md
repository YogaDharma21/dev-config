---
name: prototype
description: "Answer critical design and state questions with throwaway code, self-contained interactive HTML harnesses, or structural UI variants."
---

# Prototype

Answer an architectural, state machine, or UI layout question with throwaway code. Stop debating or speculating in conversation. Build the prototype, inspect it directly, extract the answer in one line, and preserve the prototype as evidence.

## When to Reach for It

- State machines whose edge cases or concurrent collisions are difficult to hold in memory.
- UI screens where layout hierarchy and density cannot be judged without visual comparison.
- Unsettled questions during `scout` that cannot be resolved through discussion alone.
- If the design is already known, do not prototype. Proceed to `spec` or `build`.

## Two Artifact Modes

### 1. Logic & State Prototype (.html)

A single self-contained HTML file. Zero build, zero runtime server, works offline on double-click.

Structure:
1. **Target Question Header:** Explicit single question the prototype settles.
2. **Pure Domain Module:** Isolated reducer, state machine, or pure functions in `<script>` with zero DOM dependencies. Extractable directly into production code once validated.
3. **Live State Inspector:** Tabular view of active state, transition log, and payload memory.
4. **Free-Play Triggers:** Action buttons to dispatch events in arbitrary order and test edge cases.
5. **Guided Walkthrough Tabs:** Scenario tabs (e.g. Happy Path, Timeout Collision, Retry Exhaustion) with ordered action sequences.

### 2. Structural UI Variations

Multiple structural layouts tested on a single route or page.

Rules:
1. **Structural divergence:** Variations must disagree on hierarchy, navigation, and layout. Never test superficial color or font tweaks.
2. **Realistic density:** Render against representative content volume, not empty states.
3. **Switchable:** Toggle variants using a floating bottom dock or `?variant=` query parameter.

## Prototype Discipline

1. **Throwaway code:** No unit tests, no persistence, no defensive abstractions, no database bindings.
2. **Primary source preservation:**
   - Commit prototype code to a separate throwaway branch (`prototype/<name>`) or save as a standalone artifact.
   - Never merge prototype code into default branches.
3. **Verdict extraction:**
   - Record the settlement (the verdict and the question it answered) in `scout` decisions or `spec`.
   - Feed the pure logic module or chosen layout structure directly into production implementation.
