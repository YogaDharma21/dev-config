---
name: design-craft
description: "Audit and refine UI quality in a subagent using tunable layout dials, anti-slop rules, P0-P3 severity checks, and targeted polish passes."
---

# Design Craft

Evaluate and refine interfaces beyond generic AI styling. Work runs inside a child subagent with `humanize` enforced on all UI copy and audit findings so component audits, CSS diffs, and verification previews stay isolated and only concise findings or the verified diff summary reach the main thread.

## Token & Aesthetic Alignment

- Follow `DESIGN.md` tokens when working in a Yoga UI repo.
- When working in an existing project with its own theme, inspect and preserve its CSS variables, radii, typography, and accent palette instead of overwriting them.

## Design Dials

Declare target values from 1 to 10 before modifying layout or styling:

- **Variance `1-10`:** Low for clean centered grids; high for asymmetric editorial layouts.
- **Density `1-10`:** Low for airy landing or reading views; high for compact data tables and cockpits.
- **Motion `1-10`:** Low for instant or subtle hover transitions; high for purposeful state choreography.

## Anti-Slop Bans

- Read the active `DESIGN.md` before auditing or modifying UI and enforce every color mode, token, firewall, border-nesting, radius, typography, shell, control, copy, and pre-output ban directly from it. Never rely on memorized or duplicated token lists.
- Enforce `humanize` on all UI text, labels, buttons, empty states, dynamic JS strings, and audit reports: zero parentheses in prose or labels, zero emojis, zero em/en dashes, zero marketing subtitle fluff.
- Zero fake hardware device bezels unless explicitly requested.
- Verify real responsive behavior across desktop and `390px` mobile viewports with zero horizontal overflow, zero clipped controls, and WCAG AA contrast.

## Four Targeted Modes

1. **`audit`:** Non-destructive review across accessibility, mobile `390px` responsiveness, theme consistency, and missing states. Output findings ranked `P0` to `P3` with file paths.
2. **`harden`:** Add missing loading, empty, error, disabled, and validation states plus visible keyboard focus rings.
3. **`distill`:** Strip redundant wrappers, decorative subtitle fluff, and noisy borders while keeping information clarity intact.
4. **`polish`:** Tighten alignment, vertical rhythm, micro-interactions, and responsive grid wrapping before `qa` or `launch`.
