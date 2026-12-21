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

- Apply the Copy Silence Test from `DESIGN.md`: delete any subtitle, helper text, empty-state lecture, or filler timestamp that restates a label, button, or metric.
- Require 1 to 2 Creative Signature Slot moves per primary view such as a solid `--pigment` or `--stone` focal block, asymmetric bento tension, clean pixel-halftone SVG art, slashed-zero ratio anchor, or slim telemetry strip.
- Allow max 1 non-blocking square-cell pixel-halftone art moment per primary view with active cell opacity `0.35` to `1.0`. Ban ASCII art, box-drawing wireframes, diagonal hatch lines inside chart bars, and decorative corner wireframe arcs or crosshairs on solid blocks.
- Enforce `humanize` on all UI text, labels, buttons, empty states, dynamic JS strings, and audit reports: zero parentheses in prose or labels, zero emojis, zero em/en dashes, zero marketing subtitle fluff.
- Zero unprompted purple-blue gradients, glossy blur overlays, or more than one border layer of card or calendar-cell nesting; use `border-subtle` hairlines inside outer containers.
- Zero unstyled native OS `<select>` popups, `<input type="number">` spinner boxes, unfilled range slider tracks, or raw `<input type="date">` icons; use custom `.overlay` pickers, `inputmode="decimal"`, `appearance: none` sliders with filled progress tracks, and theme-matched `color-scheme`.
- Zero vanity status pills such as Active, Online, or Operational; badges mark actionable urgency only.
- Enforce `whitespace-nowrap` on IDs, dates, ratios, and fixed two-decimal currency such as `$4,287.50`. Wrap 4+ column tables safely or collapse to row cards below `640px`.
- Match production-scale density when building real apps: full-bleed `220px` left rail shells, `Cmd+K` search bars, `8` to `12` row tables with pagination, scrollable mobile timelines with `7-day` strips, multi-section warm paper reports, and exact arithmetic across all summary ratios and totals.
- Keep bare single font family names in token manifests with separate CSS fallback arrays so browsers never fall back to serif.
- Enforce `clamp(24px,6vw,44px)` fluid display ratios with `whitespace-nowrap`, `hidden sm:table` + `sm:hidden` row cards below `640px`, borderless outer `16:9` slide frames, `82%` to `92%` peak chart bar fill height, compact `16px` to `26px` heatmap cells, and bottom tab bars on `< 640px` responsive web views.
- Enforce `gap-x-6 gap-y-2` on wrapped telemetry strips, single theme toggles per screen, content-sized Warm Stone blocks, and `24px` to `44px` capped chart bars with same-unit value ticks and single-letter or scrollable month labels on `390px`.
- Collapse desktop left rails with `hidden md:flex` and keep `min-w-0 flex-1` plus `pb-20` bottom-bar clearance on mobile, prefer `min-h-screen` natural scroll over `h-screen overflow-hidden`, set `min-w-[180px]` on narrative table columns, and keep urgent chips borderless inside cards.
- Zero fake hardware device bezels unless explicitly requested.
- Enforce `tabular-nums slashed-zero` on mono telemetry figures and ratios, `tabular-nums` on sans metrics, and minimum 4.5:1 text contrast.

## Four Targeted Modes

1. **`audit`:** Non-destructive review across accessibility, mobile `390px` responsiveness, theme consistency, and missing states. Output findings ranked `P0` to `P3` with file paths.
2. **`harden`:** Add missing loading, empty, error, disabled, and validation states plus visible keyboard focus rings.
3. **`distill`:** Strip redundant wrappers, decorative subtitle fluff, and noisy borders while keeping information clarity intact.
4. **`polish`:** Tighten alignment, vertical rhythm, micro-interactions, and responsive grid wrapping before `qa` or `launch`.
