---
name: prototype
description: "Answer critical design and state questions with throwaway code, self-contained interactive HTML harnesses, or structural UI variants."
---

# Prototype

Answer an architectural, state machine, or UI layout question with throwaway code. Stop debating or speculating in conversation. Build the prototype inside a child subagent, verify desktop and mobile responsiveness, publish live to Netlify, extract the answer in one line, and preserve the prototype as evidence.

## Execution Model

Dispatch prototype authoring, dual-viewport verification, and Netlify deployment to a child subagent using the host's native delegation tool with `humanize` enforced. The main thread receives only the live Netlify URL, local HTML path, and 1-2 line verdict, plus an interactive host HTML render when supported.

## When to Reach for It

- State machines whose edge cases or concurrent collisions are difficult to hold in memory.
- UI screens where layout hierarchy and density cannot be judged without visual comparison.
- Unsettled questions during `scout` that cannot be resolved through discussion alone.
- If the design is already known, do not prototype. Proceed to `spec` or `build`.

## Core Styling & App Design Rules

Prototypes must strictly follow the Yoga Design System in `DESIGN.md` and the host application's design tokens, with `humanize` enforced on all prototype copy and labels.

### 1. Live Tokens from `DESIGN.md`

- Read the active `DESIGN.md` directly before generating any standalone prototype and copy its current token block, firewall rules, typography, radii, controls, color mode, and anti-slop bans verbatim. Never paste or memorize stale hex codes or theme blocks inside this skill.
- When updating an existing project, preserve that project's own tokens and typography instead of overwriting them.

### 2. Zero Fake Hardware Device Frames

- **No fake device bezels:** NEVER wrap UI mockups or prototypes in simulated phone shells, laptop bezels, status bars, camera punch holes, or home indicator bars unless explicitly requested with the phrase "with phone frame".
- Render the application interface or component directly within the canvas.

### 3. Match Host App Identity

- When prototyping for a specific project such as an Android app, desktop app, or web app, inspect and mirror the actual design tokens, shape corner radii, typography, and color accents of that project.

## Two Artifact Modes

### 1. Logic & State Prototype `.html`

A single self-contained HTML file. Zero build, zero runtime server, works offline on double-click.

Structure:
1. **Target Question Header:** Explicit single question the prototype settles.
2. **Pure Domain Module:** Isolated reducer, state machine, or pure functions in `<script>` with zero DOM dependencies. Extractable directly into production code once validated.
3. **Live State Inspector:** Tabular view of active state, transition log, and payload memory.
4. **Free-Play Triggers:** Action buttons to dispatch events in arbitrary order and test edge cases.
5. **Guided Walkthrough Tabs:** Scenario tabs such as Happy Path, Timeout Collision, and Retry Exhaustion with ordered action sequences.

### 2. Structural UI Variations `.html`

Multiple structural layouts tested on a single route or page.

Rules:
1. **Structural divergence:** Variations must disagree on hierarchy, navigation, and layout. Never test superficial color or font tweaks.
2. **Realistic density:** Render against representative content volume, not empty states.
3. **Switchable:** Toggle variants using a flat top switcher bar, slim sidebar selector, or `?variant=` query parameter. Floating centered pill docks are banned.
4. **Readable Variant Cards:** Each variant option card must use `DESIGN.md` contrast tokens with zero redundant subtext.

## Standard CSS Boilerplate & Responsive Rules

Every prototype must render cleanly on both `390px` phones and desktop screens without horizontal scrolling or crushed columns:

- Use `minmax(0, 1fr)` on every multi-column CSS grid and collapse to `1fr` below `640px`.
- Set `flex-wrap: wrap` on all tab bars, chip rows, docks, and button groups.
- Constrain `<pre>`, tables, and wide panels with `max-width: 100%; overflow-x: auto;` so content never forces horizontal overflow.
- Size mobile tap controls to at least `40px` height and tighten `body` padding to `12px` on viewports under `640px`.
- **Mandatory dual-viewport check:** Before publishing or returning, inspect the rendered HTML at `390px` mobile width and desktop width via `html_preview` or headless browser, confirming `scrollWidth <= innerWidth` and zero clipped controls.

Embed the live CSS variables and firewall block directly from `DESIGN.md` in every standalone prototype HTML file, plus these responsive layout helpers using the active canvas and foreground tokens:

```css
* { box-sizing: border-box; margin: 0; padding: 0; }
html, body { max-width: 100%; overflow-x: hidden; }
body { padding: 24px; }
@media (max-width: 640px) {
  body { padding: 12px; }
}
.grid-auto {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 16px;
}
@media (max-width: 640px) {
  .grid-auto { grid-template-columns: 1fr; }
}
.wrap-row {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}
```

## Live Netlify Publishing

Always publish every interactive HTML prototype to Netlify by default when `netlify` CLI is available and authenticated so the user can open and test it immediately on phone and desktop, and redeploy in place whenever the prototype changes.

1. **Auth check:** Run `netlify status` first. If `netlify` CLI is missing or unauthenticated, report the missing setup and fall back to local HTML + inline host render without bypassing auth.
2. **Isolated publish directory:** Place the deployable files with `index.html` at the root of an isolated publish directory outside the main repo root, such as the session scratch/artifact folder or a dedicated subfolder on `prototype/<name>`. Never run `netlify link` at the main repository root so production project configs stay untouched.
3. **First publish, create site once:**
   ```bash
   netlify deploy --prod --no-build --dir "<proto-dir>" --site-name "proto-<slug>" --json
   ```
   - If the global subdomain `proto-<slug>` is taken, append a short random suffix and retry once.
   - Save the returned `site_id` and `ssl_url` in `<proto-dir>/.netlify-prototype.json` and note the `site_id` in the session summary.
4. **Prototype updates, same live URL:**
   - Update `index.html` and assets in `<proto-dir>`, then redeploy to the stored `site_id`:
   ```bash
   netlify deploy --prod --no-build --dir "<proto-dir>" --site "<site_id>" --message "Update prototype <name>" --json
   ```
   - The existing `https://<site>.netlify.app` URL updates in place across all devices.

## Prototype Discipline

1. **Throwaway code:** No unit tests, no persistence, no defensive abstractions, no database bindings.
2. **Primary source preservation:**
   - Commit prototype code to a separate throwaway branch `prototype/<name>` or save as a standalone artifact.
   - Never merge prototype code or `.netlify-prototype.json` into default branches.
3. **Verdict extraction & visual handoff:**
   - Record the settlement in `scout` decisions or `spec`.
   - Show the user an interactive HTML render via the active host's HTML/preview tools alongside the live Netlify URL when published and a 1-2 line verdict so layout or state differences are obvious at a glance.
   - Feed the pure logic module or chosen layout structure directly into production implementation.
