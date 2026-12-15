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

## Core Styling & App Design Rules

Prototypes must strictly follow the Yoga Design System (`DESIGN.md`) and the host application's design tokens.

### 1. High-Contrast Typography & Colors (No Black-on-Black)

- **Canvas & Surfaces:**
  - Canvas background: `#08090b` (`--background`). Never pitch black `#000000`.
  - Card surfaces: `#121316` (`--card`).
  - Inset panels & raised surfaces: `#17181c` (`--surface`).
  - Borders: hairline 1px `rgba(255, 255, 255, 0.07)` or `#22252a` (`--border`).
- **Typography & Readability:**
  - Primary text & titles: `#f4f4f2` (`--foreground`).
  - Secondary descriptions, details, and subtitles: `#9ca3af` / `#a0a0a5` (`--muted-foreground`).
  - Subtle captions & inactive indicators: `#6b7280` (`--subtle-foreground`).
  - **CRITICAL:** NEVER use dark gray or black text (`#000`, `#111`, `#222`, `#333`, `#444`) on dark cards or surfaces. All descriptions must achieve a minimum 4.5:1 contrast ratio against their container background.
- **Numbers & Metrics:**
  - Use `font-family: var(--font-mono)` with `font-variant-numeric: tabular-nums` for all metrics, step counters, and timer values.

### 2. Zero Fake Hardware Device Frames

- **No fake device bezels:** NEVER wrap UI mockups or prototypes in simulated phone shells, laptop bezels, status bars (`8:22 AM 4G 95%`), camera punch holes, or home indicator bars unless explicitly requested with the phrase "with phone frame".
- Render the application interface or component directly within the canvas.

### 3. Match Host App Identity

- When prototyping for a specific project (e.g. Android app, desktop app, web app), inspect and mirror the actual design tokens, shape corner radii, typography, and color accents of that project.

## Two Artifact Modes

### 1. Logic & State Prototype (.html)

A single self-contained HTML file. Zero build, zero runtime server, works offline on double-click.

Structure:
1. **Target Question Header:** Explicit single question the prototype settles.
2. **Pure Domain Module:** Isolated reducer, state machine, or pure functions in `<script>` with zero DOM dependencies. Extractable directly into production code once validated.
3. **Live State Inspector:** Tabular view of active state, transition log, and payload memory.
4. **Free-Play Triggers:** Action buttons to dispatch events in arbitrary order and test edge cases.
5. **Guided Walkthrough Tabs:** Scenario tabs (e.g. Happy Path, Timeout Collision, Retry Exhaustion) with ordered action sequences.

### 2. Structural UI Variations (.html)

Multiple structural layouts tested on a single route or page.

Rules:
1. **Structural divergence:** Variations must disagree on hierarchy, navigation, and layout. Never test superficial color or font tweaks.
2. **Realistic density:** Render against representative content volume, not empty states.
3. **Switchable:** Toggle variants using a floating bottom dock, sidebar selector, or `?variant=` query parameter.
4. **Readable Variant Cards:** Each variant option card must display its title in `#f4f4f2` and full descriptive notes in `#9ca3af` with clear contrast against `#121316` card surfaces.

## Standard CSS Boilerplate

Use this base CSS tokens block in every prototype HTML file:

```css
:root {
  --background: #08090b;
  --card: #121316;
  --surface: #17181c;
  --border: rgba(255, 255, 255, 0.07);
  --foreground: #f4f4f2;
  --muted-foreground: #9ca3af;
  --subtle-foreground: #6b7280;
  --primary: #f2f1ec;
  --primary-foreground: #0a0a0b;
  --accent: #38bdf8;
  --destructive: #f87171;
  --success: #4ade80;
  --font-sans: ui-sans-serif, system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
  --font-mono: ui-monospace, SFMono-Regular, "SF Mono", Menlo, Consolas, monospace;
  --radius-sm: 6px;
  --radius-md: 10px;
  --radius-lg: 16px;
}
* { box-sizing: border-box; margin: 0; padding: 0; }
body {
  background: var(--background);
  color: var(--foreground);
  font-family: var(--font-sans);
  line-height: 1.5;
}
/* Ensure descriptions are always high-contrast and readable */
.card-desc, p, .description {
  color: var(--muted-foreground);
  font-size: 13px;
  line-height: 1.45;
}
```

## Prototype Discipline

1. **Throwaway code:** No unit tests, no persistence, no defensive abstractions, no database bindings.
2. **Primary source preservation:**
   - Commit prototype code to a separate throwaway branch (`prototype/<name>`) or save as a standalone artifact.
   - Never merge prototype code into default branches.
3. **Verdict extraction & visual handoff:**
   - Record the settlement (the verdict and the question it answered) in `scout` decisions or `spec`.
   - Show the user an interactive HTML render or screenshot via the active host's HTML/preview tools (for example T3 Code's `html_preview` + `html_render`, or browser preview/file path in other hosts) alongside a 1-2 line verdict so layout or state differences are obvious at a glance.
   - Feed the pure logic module or chosen layout structure directly into production implementation.
