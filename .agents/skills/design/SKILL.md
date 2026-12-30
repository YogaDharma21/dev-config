---
name: design
description: "UI design, audits, polish, and throwaway interactive HTML prototypes anchored to DESIGN.md or existing app tokens with 390px and 1280px checks and Netlify publishing."
---

# Design

UI craft, audits, responsive fixes, and throwaway interactive HTML prototypes. Work runs directly on the main thread by default; use a child subagent only when the user explicitly asks. Enforce `humanize` across UI copy, labels, empty states, dynamic JS strings, audit findings, and summaries: plain words, clean periods and commas, zero parentheses in prose or labels, zero emojis, zero em or en dashes, zero marketing subtitle fluff.

Structural repo or PR diff maps belong in `code` Map mode. UI layout and flow comparisons stay here.

## Hard Source Preservation

- When updating an existing app, component, or template, inspect and preserve its CSS variables, font family, spacing, radii, layout structure, copy, routes, and brand palette.
- Apply `DESIGN.md` tokens only to greenfield work, standalone prototypes, or explicit restyle requests.
- Pause once through `orchestrate` before full redesigns, palette replacements, or token overwrites.
- Read the active `DESIGN.md` live before generating or auditing any UI. Never duplicate or rely on memorized hex codes or CSS boilerplate inside this skill.
- When prototyping for a specific Android, desktop, or web app, inspect and mirror its actual corner radii, typography, and color tokens.

## Four Design Dials

Declare target values from 1 to 10 before modifying layout or styling:

- Density `1-10`: low for calm reading or showcase views; high for dense tables and tools.
- Variance `1-10`: low for focused utility grids; high for asymmetric editorial hierarchy.
- Motion `1-10`: low for crisp mechanical feedback; high for purposeful state choreography.
- Quietness `1-10`: how aggressively extra labels, counters, borders, and controls stay removed.

## Anti-Slop Rules

- Enforce every active color mode, firewall, border-nesting cap, radius rule, typography floor, shell rule, control rule, copy silence rule, and pre-output ban directly from `DESIGN.md`.
- Zero `|` pipe separators, decorative status dots, rainbow lifecycle badges, floating glassmorphism blur, dead controls, or `href="#"` links.
- Zero fake phone or laptop bezels, status bars, camera punch holes, or home indicator bars unless the user explicitly asks `with phone frame`.

## Four Refinement Modes

1. `audit`: non-destructive review across accessibility, `390px` mobile fit, theme consistency, contrast, and missing states. Output findings ranked `P0` to `P3` with file paths.
2. `harden`: add missing loading, empty, error, disabled, and validation states plus visible keyboard focus rings.
3. `distill`: strip redundant wrappers, subtitle fluff, and noisy borders while keeping clarity intact.
4. `polish`: tighten alignment, vertical rhythm, micro-interactions, and responsive grid wrapping before `code` QA or Launch mode.

## Throwaway Prototype Modes

Use prototypes only when state collisions or layout hierarchy cannot be judged in text. If the design is already known, skip prototyping and move to `code`.

### Logic and State Prototype `.html`

Single offline self-contained file with zero build and zero runtime server:

1. Target question header stating the single question the prototype settles.
2. Pure domain reducer or state machine in `<script>` with zero DOM dependencies so it can be extracted straight into production code.
3. Live state inspector showing active state, transition log, and payload memory.
4. Free-play triggers dispatching events in arbitrary order to expose edge cases.
5. Guided walkthrough tabs for ordered scenarios such as happy path, timeout collision, and retry exhaustion.

### Structural UI Variations `.html`

Multiple layouts tested on one route or page:

1. Structural divergence across hierarchy, navigation, and layout rather than cosmetic color or font tweaks.
2. Realistic content density instead of empty placeholder states.
3. Flat top switcher bar, slim sidebar selector, or `?variant=` query parameter. Floating centered pill docks are banned.
4. Readable contrast variant cards styled with live `DESIGN.md` tokens and zero redundant subtext.

Prototype discipline: zero unit tests, zero persistence, zero defensive abstractions, and zero database bindings.

## Responsive Layout and Dual-Viewport Check

- Put `minmax(0, 1fr)` on every multi-column CSS grid and collapse to `1fr` below `640px`.
- Set `flex-wrap: wrap` on tab bars, chip rows, and button groups.
- Wrap `<pre>`, tables, and wide panels with `max-width: 100%; overflow-x: auto;`.
- Enforce `44px` minimum mobile tap targets matching `DESIGN.md`, and tighten body padding below `640px`.
- Verify every screen and prototype at both `390px` and `1280px` via host preview or headless browser before returning. Confirm `document.documentElement.scrollWidth <= window.innerWidth`, zero clipped controls, and WCAG AA contrast.

## Netlify Publishing for Prototypes

Publish interactive HTML prototypes when `netlify` CLI is installed and authenticated.

1. **Auth check:** Run `netlify status` first. If missing or unauthenticated, report the gap and fall back to local HTML plus inline host render without bypassing auth.
2. **Isolated directory:** Place deployable files with `index.html` at the root of an isolated publish directory outside the main repo root, such as the scratch folder or a subfolder on `prototype/<name>`. Never run `netlify link` at the main repo root.
3. **First publish:**
   ```bash
   netlify deploy --prod --no-build --dir "<proto-dir>" --site-name "proto-<slug>" --json
   ```
   Append a short suffix and retry once if the subdomain is taken. Save `site_id` and `ssl_url` inside `<proto-dir>/.netlify-prototype.json`.
4. **Update in place:**
   ```bash
   netlify deploy --prod --no-build --dir "<proto-dir>" --site "<site_id>" --message "Update prototype <name>" --json
   ```
5. **Branch isolation:** Commit prototype files only to a throwaway `prototype/<name>` branch or save as a standalone artifact. Never merge prototype code or `.netlify-prototype.json` into default branches.

## Output Handoff

Return live Netlify URL when published, local HTML path, viewport check result, and a 1 to 2 line verdict or ranked `P0` to `P3` audit list. Include an interactive host HTML render only when it helps compare or review the layout.
