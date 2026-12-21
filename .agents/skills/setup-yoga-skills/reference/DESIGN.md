# Yoga Design System - Dark Software Spec

Dark-only software design system for tools, workstations, spatial consoles, and developer IDEs.
Never generate light mode, warm paper, theme toggles, generic KPI-card bento dashboards, or pitch black `#000000`.
At least 50% of the viewport must be the real working instrument, using a distinct shell geometry per software category.

## 1. Non-Negotiable Head & Style Firewall

Include this exact `<style id="css-firewall">` block verbatim inside `<head>` and delete any `Material+Symbols+Outlined` link.
Ignore Stitch's injected MD3 color keys, `"DEFAULT": "0.125rem"` radius alias, and double-quoted multi-font arrays.

```css
:root, html {
  color-scheme: dark;
  --bg-abyss: #0b0b0f;
  --bg-canvas: #101015;
  --bg-rail: #14141b;
  --bg-panel: #191922;
  --bg-raised: #21212c;
  --bg-active: #2a2a38;
  --border: rgba(255, 255, 255, 0.09);
  --border-subtle: rgba(255, 255, 255, 0.05);
  --border-strong: rgba(255, 255, 255, 0.16);
  --fg: #ecece6;
  --fg-muted: #9ea1ad;
  --fg-subtle: #8d92a2;
  --signal: #93add4;
  --signal-solid: #506384;
  --signal-fg: #f4f5f7;
  --signal-soft: rgba(147, 173, 212, 0.14);
  --ok: #86bf96;
  --ok-bg: rgba(134, 191, 150, 0.13);
  --warn: #ddb978;
  --warn-bg: rgba(221, 185, 120, 0.13);
  --err: #e28d82;
  --err-bg: rgba(226, 141, 130, 0.14);
  --led-off: #1f1f29;
  --track-1: #93add4;
  --track-2: #86bf96;
  --track-3: #ddb978;
  --track-4: #c49ba6;
  --track-5: #9aa4b2;
  --track-6: #b0afa6;
}
body, button, input, textarea, h1, h2, h3, h4,
.font-sans, [class*="font-body"], [class*="font-headline"], [class*="font-label"] {
  font-family: "IBM Plex Sans", system-ui, sans-serif !important;
}
body { background-color: var(--bg-canvas); color: var(--fg); }
.mono, code, pre, kbd, [class*="font-mono"] {
  font-family: "IBM Plex Mono", ui-monospace, Menlo, monospace !important;
  font-variant-numeric: tabular-nums slashed-zero !important;
}
[class*="text-label-caps"] { font-size: 11px !important; }
.overlay, [class*="backdrop-blur"] {
  background-color: rgba(25, 25, 34, 0.96);
  border: 1px solid var(--border);
  border-radius: 12px;
  box-shadow: 0 16px 32px -12px rgba(0, 0, 0, 0.72);
  backdrop-filter: none !important;
  -webkit-backdrop-filter: none !important;
}
```

- Never set `overflow: hidden` on `html` or `body` inside CSS.
- Never set `user-select: none` on `body`, `<pre>`, `<code>`, or inspector panes; apply `select-none` strictly to drag handles or rulers.
- Never invent neon cyan `#38bdf8`, electric purple gradients, or teal-slate `#0f1418`.
- Keep `--track-1` through `--track-6` exact; never paint healthy channels with `--err` `#e28d82`.
- Use explicit arbitrary radii `rounded-[2px]`, `rounded-[4px]`, `rounded-[6px]`, `rounded-[8px]`, `rounded-[12px]`, `rounded-[9999px]`. Never write `rounded DEFAULT` or `rounded lg`.
- Use `#0b0b0f` ink on `#93add4` solid signal buttons for `~8.2:1` WCAG AAA contrast; never use `#264162` on `#93add4`.
- Load `IBM Plex Sans` and `IBM Plex Mono` with full fallback arrays; draw inline `16x16` `stroke="currentColor"` SVGs and one custom `16x16` product brand mark. Never render `material-symbols-outlined` ligatures in `<body>`.

## 2. Hard Visual, Copy, Border, and Control Bans

- Strict `11px` floor everywhere, including SVG `<text>`, meter ticks, ruler labels, chips, and badges. Zero `text-[9px]`, `text-[10px]`, `font-size="9"`, or `font-size="10"`.
- Zero `border` classes on any child card, input, chip, badge, keycap, clip, readout, or well inside `<header>`, `<section>`, `<aside>`, or `.overlay`. Separate outer panes with one `1px` `border-white/[0.09]` hairline; use tonal fills `bg-[#0b0b0f]`, `bg-[#14141b]`, or `bg-[#21212c]` inside.
- Zero `ACTIVE`, `Online`, `Live`, `Healthy`, `Operational`, `Connected`, or `PILOTAGE ACTIVE` vanity text, and zero meta names like `Yoga Dark`.
- Zero em dashes, en dashes, emojis, ASCII `->` arrows, or parentheses inside `<title>`, UI labels, filter counts, badges, `<pre>` comments, or dynamic JS strings. Use plain ASCII `-` in `<title>`.
- Zero cliché names: `Kestrel`, `Northstar`, `Vespera`, `Meridian`, `Halcyon`, `Helios`, `Nexus`, `Apex`, `Aether`, `Orion`, `Vanguard`, `Nebula`, `Elena Vance`, `M. Vance`, `S. Patel`, `A. Chen`.
- Zero raw native `<select>`, `<input type="number">`, or `<input type="date">`. Build compact dark `.overlay` listbox popovers or `inputmode="decimal"` fields.
- Zero `backdrop-blur-*` Tailwind classes, zero `<pattern>` hatches, zero `shadow` on static panels/thumbs, zero `pb-1` floated nav underlines.
- Zero `href="#"`, zero dead bell/settings/terminal icons, zero `setTimeout` label resets or focus hacks, zero unused state sets, and zero `throw` statements inside boot/fixture validation.
- Every visible button, rail icon, tab, slider, filter chip, and `<kbd>` shortcut must run real JS that mutates DOM across all dependent panes. Omit any chrome you do not wire.

## 3. Tokens & Typography Scale

| Role | Token / Size | Details |
|---|---|---|
| Abyss / Canvas / Rail | `#0b0b0f` / `#101015` / `#14141b` | Recessed wells, viewport base, docked sidebars |
| Panel / Raised / Active | `#191922` / `#21212c` / `#2a2a38` | Overlays, hover rows, pressed controls and keycaps |
| Text fg / muted / subtle | `#ecece6` / `#9ea1ad` / `#8d92a2` | Verified `4.57:1+` AA contrast on `--bg-active` |
| Signal / Solid / Soft | `#93add4` / `#506384` / `rgba(147,173,212,0.14)` | Sole focal accent, active cursors, selection fill |
| OK / Warn / Err | `#86bf96` / `#ddb978` / `#e28d82` | LEDs and semantic diffs only |
| Track cycle 1-6 | `#93add4` `#86bf96` `#ddb978` `#c49ba6` `#9aa4b2` `#b0afa6` | Reusable palette cycle, not a 6-row cap |
| Meta / Label / Code | `11px` mono / `12px` sans / `12px` mono | Right-align numbers, left-align text, `whitespace-nowrap` on IDs/dates |
| Body / Title / Heading | `13px` / `14px` / `18px` sans | `600` weight on titles; `1.3` to `1.4` line height |
| Metric / Focal | `22px` / `clamp(24px,5vw,32px)` mono | Apply `.mono` for `tabular-nums slashed-zero` |

## 4. Shell Skeletons & Mobile 390px Contract

- Set `min-h-screen lg:h-screen lg:overflow-hidden flex flex-col` on `<body>`.
- Keep `<header>` single-row `h-11` on mobile with at most 3 compact clusters; move secondary dropdowns such as timebase into mobile tabs below `1024px` and hide subtitles, BPM, `<kbd>` chips, and secondary timestamps via `hidden sm:flex`.
- Forbid duplicate visible navigation bars pointing at already-visible desktop panes; hide redundant top nav tabs on `lg:`.
- Use `min-h-8 h-auto py-1 flex-wrap gap-2 overflow-hidden` on inner pane headers with `whitespace-nowrap shrink-0` buttons and chips.
- Always pair `lg:hidden` bottom `<nav>` with `hidden lg:flex` or `lg:block` on desktop panes, never `md:flex`.
- Keep default desktop pane tagged `lg:flex` or `lg:block`, and reset pane visibility on `matchMedia('(min-width: 1024px)')` change so resizing up never strands a pane hidden.
- Put `flex-1 min-h-0 min-w-0` on toggled panes as **direct siblings** of `<main>`, with zero intermediate `flex-1` wrapper divs. Always declare an explicit viewport height floor such as `min-h-[calc(100dvh-88px)] lg:min-h-0 lg:h-full` on full-bleed mobile canvas or absolute-child graph hosts inside `body.min-h-screen` so children never collapse to `0px`.
- Size sticky mobile timeline/Gantt label columns to fit the longest domain ID at `12px` mono such as `w-28` minimum, and fill mobile primary tabs below compact summary cards with upcoming rows or key telemetry so vertical dead void stays under `25%`.
- Never pair `flex-1` with percentage widths like `lg:w-[58%]`; use CSS Grid fractions `lg:grid-cols-[minmax(0,58fr)_minmax(0,42fr)]`.
- Put `pb-11 lg:pb-0` on `<main>` above fixed `h-11 bottom-0` mobile `<nav>`.

```js
function setMobileTab(activeId, allIds) {
  for (const id of allIds) {
    const el = document.getElementById(id);
    if (!el) continue;
    const on = id === activeId;
    el.classList.toggle('hidden', !on);
    el.classList.toggle('flex', on);
  }
}
```

- **Shell A - Instrument / Scope / Bottom-Dock Workstation:** `lg:grid lg:grid-rows-[minmax(0,1fr)_292px] lg:grid-cols-[minmax(0,1fr)_340px]` with flat siblings top wide canvas `lg:col-span-2`, bottom-left control deck, bottom-right inspector/curve; or top canvas + right rail `lg:grid-cols-[minmax(0,1fr)_300px]` for oscilloscopes/analyzers. Mobile nav `grid-cols-3`.
- **Shell B - Infinite Canvas / Spatial Map / Node Graph:** `<main class="relative flex-1 flex flex-col min-h-0 pb-11 lg:pb-0 lg:block">` with `#pane-canvas` using `relative flex flex-col flex-1 min-h-[calc(100dvh-88px)] lg:h-full`, inner `<svg class="flex-1 w-full min-h-0" preserveAspectRatio="xMidYMid meet">`, floating controls `bottom-[60px] lg:bottom-4`, and corner `.overlay` cards capped at `lg:w-[260px] lg:max-h-[340px]` leaving `>= 55%` center canvas open. Mobile nav `grid-cols-4` so all telemetry stays reachable on `390px`.
- **Shell C - Activity Rail / Split Timeline + Diff IDE:** `hidden lg:flex w-11 shrink-0` rail beside `lg:grid lg:grid-rows-[minmax(240px,46%)_minmax(0,1fr)] lg:grid-cols-[minmax(0,58fr)_minmax(0,42fr)]` with flat siblings top wide timeline/map `lg:col-span-2`, bottom-left log/diff/schedule, bottom-right detail/telemetry plot. Mobile nav `grid-cols-3`.
- **Shell D - Dense Workspace / Table:** `hidden lg:flex w-[220px]` rail, `h-12` breadcrumb with one `Cmd+K` search, sortable `10` to `12` row table with pagination.

## 5. Single-Assertion Data & Craft Invariants

- Escape all dynamic code/log/label HTML via `const escapeHtml = s => String(s).replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));`.
- Style custom `<input type="range">` with paired `::-webkit-slider-runnable-track` AND `::-moz-range-track` `--pct` gradient rules, updated via `el.style.setProperty('--pct', pct + '%')` on load and every `input` event.
- Exclude only text/search inputs from `Space` hotkeys so dragging a slider never blocks `Space` playback.
- Never wipe `innerHTML` on `pointerdown` before reading/dragging a child element, and never compute drag anchors via `getBoundingClientRect()` inside loops; update classes, styles, and SVG paths in place from state coordinates.
- Render high-density waveforms, traces, and procedural previews on DPR-aware HTML5 `<canvas>` with `ResizeObserver` and HTML axis/tick labels at `>= 11px` CSS size; never distort text or circles with `preserveAspectRatio="none"` or shrink `1000px` SVG `viewBox` labels to `4px` on `390px`.
- Plot curves, polar arcs, and live markers as sampled polylines from one shared math function using shortest modular angle delta across `0/360`, never detached quadratic Bezier control points; inset polar/diagram cardinal labels `>= 36px` inside `viewBox` or render as HTML outside the circle.
- Compute `fitView()` zoom and pan from real axis-aligned node bounding boxes strictly inside unobstructed viewport insets minus floating panel widths, staggering multi-node graphs in 2 balanced rows so cables never run behind unrelated nodes.
- On mobile `390px` Gantt/waterfall/timeline tracks: cap sticky left label column at `w-24` on `< sm` and `sm:w-56` on desktop, give schedule pills `min-w-[38px]` inside `overflow-x-auto`, and show compact selected-item details below short timelines so no `> 25%` dead void appears.
- On filter or search changes, auto-select `filtered[0]` whenever the active selection falls outside the filtered result set, then re-render every dependent pane together.
- Render real algorithm output inside procedural previews matching every exposed uniform slider, and derive oscilloscope/chart measurements, decode frame timestamps, and SNR curves directly from the live generator functions with opaque pill backgrounds behind edge-crossing text.
- Render at least `8` to `12` realistic domain items filling `>= 75%` of pane height with zero large dead black voids.
- On horizontal timelines, waterfalls, or Gantt tracks: put ruler inside `<div class="flex-1 pr-[64px]"><div class="relative w-full h-full"></div></div>` matching bar tracks exactly, placing ticks at `left: (t / total) * 100%` with `t < 24` on 24h axes, subtle vertical gridlines across row tracks, live cursor flags in a separate top rail above hour labels, and auto-scroll mobile timelines near the active cursor on load.
- Derive waveform traces, trigger threshold lines, and axis tick labels from one shared projection helper such as `voltsToY(v)` inside canvas coordinates; zoom horizontal timebases by `tb / baseTb` while keeping signal frequency readouts invariant; draw digital logic traces as strict orthogonal steps with vertical transitions at every boundary including inter-frame gaps.
- Render live procedural shader previews with WebGL or dirty-rendered offscreen half-res buffers targeting `60 FPS`, freeze FPS text to `Paused` when stopped, wire every displayed uniform slider inside exported code, and keep default `fitView()` zoom at `>= 0.85` with forward non-crossing cable routing.
- Keep effective rendered text `>= 11px` even after SVG `viewBox` or CSS `scale()` transforms, e.g. set SVG `font-size="13"` inside shrunk plots.
- Derive active button, chip, and popover styles solely from central state, clear dependent panes with an empty state message on zero-match filters, and wire or delete every shortcut hint in `title` attributes.
- Wrap wide timelines in `overflow-x-auto` with `min-w-[680px]` inner track and `sticky left-0 z-10 w-36 sm:w-56` label column so `>= 240px` stays visible for bars on `390px`.
- Stack diff/code comparisons behind a `Before / After` tab switch below `1536px` using `whitespace-pre overflow-x-auto`; never use `break-all`.
- Keep every fixture mathematically self-consistent: child timestamps clamped silently inside parent bounds via non-throwing `clamp()`, plots and live dots computed from one shared math function, SVG `<text>` emitted by JS from the same scale helper as curves/gridlines, and zero `preserveAspectRatio="none"` on SVGs containing circles or crisp markers.
- Keep pairwise SVG labels `>= 110px` apart or offset outward perpendicular to nodes/quays; never use `preserveAspectRatio="xMidYMid slice"` on interactive maps/canvases; inset edge coordinate ticks `>= 36px` inside `viewBox`.
- On spatial/map mobile views, reframe `viewBox` cleanly so active entities stay centered and unclipped on `390px`.
- On node graphs and spatial maps, route Bezier cables/lanes cleanly between port anchors or quay faces without crossing over node bodies or labels.
- Put interactive overlay handles such as cursors or drag thumbs strictly above `<canvas>` using `z-20`, or add `pointer-events-none` to the canvas when overlay handles own pointer capture.
- Name DOM element refs with an `El` suffix distinct from numeric telemetry variables so a local math value never shadows a DOM node inside active-window branches.
- Enforce symmetric mobile-to-desktop tab cleanup: strip every mobile-only class such as `w-full` and `h-full` whenever `matchMedia('(min-width: 1024px)').matches` is true.
- Never write blanket `svg text { font-size: 11px; }` CSS rules that override scaled `viewBox` presentation attributes; set computed `11 / scale` font sizes directly on scaled SVG labels.
- Enforce strictly monotonic left-to-right column indices in DAG/node-graph layouts so edges never route backward behind cards, and use mathematically valid Rodrigues RGB rotation for hue-shift shader nodes.
- Scope global search clearly: filtering a parent schedule/list must never falsely wipe child detail rows lacking the parent's field such as `station`.
- Bind chart/oscilloscope trace amplitudes directly to the labeled per-division graticule constant, and test active-window live states, handle hit-testing, and mobile-to-desktop resize before sign-off.
- On SQL/DB/API views, key diffs by `item.id` with valid engine semantics: never invent `Index Only Scan` on `UPDATE`, never emit MySQL `USE INDEX` inside PostgreSQL, preserve `SERIALIZABLE` / `acks=all`, and filter `Errors` strictly on `item.isError`.
- On copy buttons, copy real protocol text such as `SQL`, `CLI`, `grpcurl`, `cURL`, or `JSON` and persist `Copied` state until selection changes without `setTimeout`.
- Close modals and custom popovers on `Escape` and backdrop click, calling `.focus()` synchronously after unhiding.
- Verify every declared state set is actually read during rendering; delete unimplemented controls instead of leaving dead placeholders.
- Keep every text-driven metric and status badge dynamic; show `Showing X / Y - Scroll` computed from rendered viewport height.
- Transitions use `120ms cubic-bezier(0.2, 0, 0, 1)`; `100ms` `scale(0.98)` on compact buttons only.

## 6. Pre-Output Check

- Confirm `<style id="css-firewall">` verbatim, `color-scheme: dark`, `tabular-nums slashed-zero`, `sub11=0` including SVG, zero serif fallback, zero `blur`, zero `overflow: hidden` on `html`/`body`.
- Confirm zero banned names, zero parens/em-en dashes/`->`/`ACTIVE`/`Connected`, zero raw `<select>`, zero nested `border` inside panes or `.overlay`, zero `setTimeout`, zero `material-symbols-outlined`.
- Confirm single-row `h-11` mobile header, visible `bottom-0` tab bar, `lg:flex`/`lg:block` resize safety, zero horizontal document overflow at `390px`, and 100% live wired JS controls.
