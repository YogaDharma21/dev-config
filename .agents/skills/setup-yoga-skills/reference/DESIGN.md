# Yoga Design System - Dark Software Spec

Dark-only software design system for tools, workstations, spatial consoles, and developer IDEs.
Never generate light mode, warm paper, theme toggles, generic KPI-card bento dashboards, or pitch black `#000000`.
At least 50% of the viewport must be the real working instrument, using a distinct shell geometry per software category.

## 1. Non-Negotiable Head & Style Firewall

Include this exact `<style id="css-firewall">` block semantically intact inside `<head>` and delete any `Material+Symbols+Outlined` link.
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
body { background-color: var(--bg-canvas); color: var(--fg); font-size: 13px; }
html { font-size: 16px; }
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

- Keep `<style id="css-firewall">` semantically exact in its own tag; place `box-sizing: border-box`, `margin: 0`, `padding: 0`, `-webkit-font-smoothing`, grid, scrollbar, and slider CSS inside `<style id="app-styles">` directly after it.
- Never put raw `overflow: hidden` on `html` or `body` inside CSS stylesheets; Tailwind `lg:overflow-hidden` and mobile split-shell `h-[100dvh] overflow-hidden` are allowed only when internal list panes scroll via `min-h-0 flex-1 overflow-y-auto`.
- Never set `user-select: none` on `body`, `<pre>`, `<code>`, or inspector panes; apply `select-none` strictly to drag handles or rulers.
- Never invent neon cyan `#38bdf8`, electric purple gradients, or teal-slate `#0f1418`.
- Keep `--track-1` through `--track-6` exact; never paint healthy channels with `--err` `#e28d82`.
- Use explicit arbitrary radii `rounded-[2px]`, `rounded-[4px]`, `rounded-[6px]`, `rounded-[8px]`, `rounded-[12px]`, `rounded-[9999px]`. Never write `rounded DEFAULT` or `rounded lg`.
- Use `#0b0b0f` ink on `#93add4` solid signal buttons for `~8.2:1` WCAG AAA contrast; never use `#264162` on `#93add4`.
- Load `IBM Plex Sans` and `IBM Plex Mono` with full fallback arrays; draw inline `16x16` `stroke="currentColor"` SVGs and one custom `16x16` product brand mark. Never render `material-symbols-outlined` ligatures in `<body>`.

## 2. Hard Visual, Copy, Border, and Control Bans

- Strict `11px` floor everywhere, including SVG `<text>`, meter ticks, ruler labels, chips, and badges. Zero `text-[9px]`, `text-[10px]`, `font-size="9"`, or `font-size="10"`.
- Zero `border` classes on any child card, input, chip, badge, keycap, clip, readout, or well inside `<header>`, `<section>`, `<aside>`, or `.overlay`; separate outer panes with one `1px` `border-white/[0.09]` hairline and use tonal fills inside. Carve-out: table row dividers, dashed cursor lines, and node socket cutout rings are exempt.
- Zero `ACTIVE`, `Online`, `Live`, `Healthy`, `Operational`, `Connected`, or `PILOTAGE ACTIVE` vanity text, and zero meta names like `Yoga Dark`.
- Zero em dashes, en dashes, emojis, ASCII `->` arrows, Unicode `→` arrows, or parentheses inside `<title>`, UI labels, filter counts, badges, `<pre>` comments, or dynamic JS strings. Use plain ASCII `-` in `<title>` and plain `to` between numeric ranges such as `018° to 194°`.
- Delete any `Material+Symbols+Outlined` stylesheet `<link>` from `<head>`.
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

- Set `min-h-screen lg:h-screen lg:overflow-hidden flex flex-col` on `<body>`; on mobile split/list shells where a list pane sits below a pinned header and `h-11` bottom nav, use `h-[100dvh] overflow-hidden` or explicit `min-h-0 flex-1 overflow-y-auto` on the list pane so `bodyScrollH` stays locked to `844px` and the header never scrolls off-screen.
- Keep `<header>` single-row `h-11` on mobile with at most 3 compact clusters using `<div role="group">` for transport buttons so the bottom `h-11` tab bar is the sole `<nav>` landmark; never duplicate the same desktop readout such as timebase inside both `<header>` and an inner pane status strip; move secondary dropdowns such as timebase into mobile tabs below `1024px` and hide subtitles, BPM, `<kbd>` chips, and secondary timestamps via `hidden sm:flex`.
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

- **Shell A - Instrument / Scope / Bottom-Dock Workstation:** `lg:grid lg:grid-rows-[minmax(0,1fr)_292px] lg:grid-cols-[minmax(0,1fr)_340px]` with flat siblings top wide canvas `lg:col-span-2`, bottom-left control deck, bottom-right inspector/curve; or top canvas + right rail `lg:grid-cols-[minmax(0,1fr)_300px]` to `320px` for oscilloscopes/analyzers. Mobile nav `grid-cols-3`.
- **Shell B - Infinite Canvas / Spatial Map / Node Graph:** `<main class="relative flex-1 flex flex-col min-h-0 pb-11 lg:pb-0 lg:block">` with `#pane-canvas` using `relative flex flex-col flex-1 min-h-[calc(100dvh-88px)] lg:h-full`, inner `<svg class="flex-1 w-full min-h-0" preserveAspectRatio="xMidYMid meet">`, floating controls `bottom-[60px] lg:bottom-4`, and corner `.overlay` cards capped at `lg:w-[260px] lg:max-h-[340px]` leaving `>= 55%` center canvas open. Mobile nav `grid-cols-4` so all telemetry stays reachable on `390px`.
- **Shell C - Activity Rail / Split Timeline + Diff IDE:** `hidden lg:flex w-11 shrink-0` rail beside `lg:grid lg:grid-rows-[minmax(288px,49%)_minmax(0,1fr)] lg:grid-cols-[minmax(0,58fr)_minmax(0,42fr)]` with flat siblings top wide timeline/map `lg:col-span-2`, bottom-left log/diff/schedule, bottom-right detail/telemetry plot. Guarantee `rowCount * rowHeight <= topPaneHeight - headerHeight - rulerHeight` so zero bottom rows clip at `1280x800`. Mobile nav `grid-cols-3`.
- **Shell D - Dense Workspace / Table:** `hidden lg:flex w-[220px]` rail, `h-12` breadcrumb with one `Cmd+K` search, sortable `10` to `12` row table with pagination.

## 5. Single-Assertion Data & Craft Invariants

- Escape dynamic code, log, and label HTML via `const escapeHtml = s => String(s).replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));`.
- Style `<input type="range">` with `height: 16px; background: transparent;` plus paired `::-webkit-slider-runnable-track` and `::-moz-range-track` `4px` `--pct` gradient rules updated on load and every `input` event; never rebuild `<input type="range">` nodes inside their own `input` listener or from sibling viewport handlers; exclude all `<input>`, `<textarea>`, `<button>`, and `<a>` from global `Space` hotkeys; declare `:focus-visible` directly in `#app-styles` alongside `outline: none` without stacking a second Tailwind `focus-visible:ring-*` halo, and include `aria-valuetext` on `role="slider"` cursor handles and `.node-card` controls.
- Never wipe `innerHTML` on `pointerdown` before dragging a child element or call `getBoundingClientRect()` inside drag loops; update classes, styles, and SVG paths in place from state.
- Put interactive overlay handles above `<canvas>` at `z-20`, or add `pointer-events-none` to the canvas; wrap draggable hairline cursors inside `24px`-wide transparent hit targets.
- Render high-density waveforms, traces, and procedural shader previews on DPR-aware HTML5 `<canvas>` or WebGL with `ResizeObserver`, targeting `60 FPS` and freezing FPS text to `Paused` when stopped. Never distort text or circles with `preserveAspectRatio="none"`.
- Never override `font-size` on `html`; keep `html { font-size: 16px; }` intact and set `font-size: 13px` on `body` only so Tailwind `rem` tokens and `44px` `h-11` mobile bars never silently shrink by `18.75%`.
- Bind every stacked analog or digital band, graticule, and delta cursor to one shared `timeToX` transform mapping `0..total` strictly inside `plotLeft..plotRight` with one `voltsToY` projection matching labeled per-division constants; never mix `[0, w]` and `[gutter, w]` scales; draw reference/trigger badge plates last after every stroke checking collisions against every overlaid axis label including secondary trace offset markers such as `-1.9V`; keep signal frequency invariant with zero min-period clamps; draw digital buses as strict orthogonal steps with clamped protocol framing `const availGap = Math.max(0, gapPx - 1); const csLeadPx = Math.min(0.5 * bitW + 4, availGap * 0.65); const csTrailPx = Math.min(4, availGap - csLeadPx);` strictly for canvas drawing while keeping inspector `µs` readouts bound to constant physical timings so resizing viewports never mutates reported microseconds; hide hex pills or render compact `34px` plates when `frameW < 64`; pair `pointerup` with `pointercancel`.
- Never read synchronous `offsetHeight` immediately after injecting Tailwind Play CDN markup to anchor SVG connectors; pin socket dots directly on card borders with CSS `position: absolute`, place cable `<svg>` below cards, recompute paths and `fitView()` inside `ResizeObserver` plus `document.fonts.ready`, and update cached `<path>` `d` attributes in place during `pointermove` using cached heights.
- Structure multi-node graphs as strict forward multi-rank parallel DAGs with zero serpentine same-row loops so every edge strictly advances along the primary axis with `>= 56px` rank gap and exact aligned centerline X coordinates; size graphs to fit `>= 0.85` to `1.0` zoom on `1280x800` and include Bezier control points inside `fitView()`. Below `1024px` on `390px` mobile, lock `<body>` to `h-[100dvh] overflow-hidden lg:h-screen` and render a clean vertically stacked scrollable DAG card list with `pb-6` clearance at `1.0` scale, grouping parallel sibling nodes side-by-side with dual-lane downward arrows on every split/merge boundary, stacked `In`/`Out` port lines without ellipsis truncation, compact stacked footer metadata on narrow 2-column cards, category tags off narrow `160px` title rows, and `From`/`To` badges instead of misleading arrows between siblings; scroll the matching mobile card into view on Library clicks rather than panning a hidden desktop transform layer so every rendered font pixel stays `>= 11px`, nothing hides behind the bottom nav, and `overflowCount === 0`. Put `overflow-hidden` on floating `.overlay` cards so square inner wells clip cleanly to rounded corners. Never put `inset-0` on scaled `#graph-transform` wrappers; size `#graph-transform`, `#cables-svg`, and `#nodes-layer` tightly to node bounding box plus `64px` margin instead of hardcoded `4000px`. Lock port orientation strictly to the primary flow axis, Bezier tangent `Math.min(gap / 2, Math.abs(dy) * 0.45)`, `overflow-hidden` card shells using outer `outline` selection rings above tinted child headers, and exact Rodrigues RGB rotation for hue-shift shaders.
- Render `8` to `12` realistic domain items filling `>= 75%` of pane height with zero dead voids or partial bottom-row clipping; pair fixed short protocol tables such as 4-row `Decoded SPI` with a compact `grid-cols-3` detail inspector inside a `756px` desktop right-rail budget so zero bottom values clip at `1280x800`; put `h-full overflow-hidden` on desktop rails and `overflow-hidden` on flex wrappers around `aside` and `main` so pinned bottom rail controls stay `bottom <= innerHeight` at `1280x800`; inset polar skyplot cardinal labels `>= 8px` outside the horizon circle with `role="img"` and descriptive `aria-label`; make desktop rail buttons run real focus, expand, or cycle actions instead of no-op `scrollIntoView()`; keep sticky row labels one z-tier above scrolling cursors; ban `sticky top-0` inside inner desktop `lg:h-screen lg:overflow-hidden` scroll panes, keeping `sticky left-0` solely for horizontal mobile timeline ID columns.
- On timelines, waterfalls, and Gantt tracks: keep ruler inside `<div class="flex-1 pr-[64px]"><div class="relative w-full h-full"></div></div>` matching bar tracks, stop 24h loops at `t < 24`, add subtle vertical gridlines, draw duration bars true-to-scale with separate non-overlapping opaque `bg-panel`-backed label chips including selected states using `bg-active` or opaque layered tint rather than bare translucent fills, enforce strict z-index ladder gridlines `z-0`, bars `z-10`, UTC cursor `z-20`, opaque station chips `z-[25]`, sticky row labels `z-30`, top-strip UTC flag `z-30`, sticky header corner `z-40`, place live cursor flags in a separate top rail clamped by measured badge half-width pixels refreshed via `ResizeObserver`, and auto-scroll mobile timelines near the cursor on load.
- On mobile `390px` timelines: wrap wide tracks in `overflow-x-auto` with `min-w-[680px]` inner width, size sticky left labels to fit the longest ID such as `w-28` minimum, use `shrink-0 lg:flex-1` so upcoming lists claim excess portrait height sorted upcoming relative to current UTC time first, and hide `J / K` keyboard hints via `hidden lg:inline`.
- Scope global search clearly so filtering a parent schedule never falsely wipes child detail rows lacking the parent's field; auto-select `filtered[0]` when active selection disappears, clear dependent panes with an empty state on zero matches, and derive active button/chip/popover styles solely from central state.
- Name DOM element refs with an `El` suffix distinct from numeric telemetry variables so local math never shadows a DOM node in active-window branches.
- Enforce symmetric mobile-to-desktop tab cleanup: strip every mobile-only class such as `flex`, `w-full`, and `h-full` whenever `matchMedia('(min-width: 1024px)').matches` is true.
- Wire `Escape`, outside click, and `aria-expanded` on every custom popover and modal; put `aria-haspopup="listbox"` on triggers, `role="listbox"` and `role="option"` with `aria-selected` on pickers, and `ArrowDown`/`ArrowUp` option focus traversal; guard global arrow/JK hotkeys while any popover is open; put `role="dialog"`, `aria-modal="true"`, and `aria-labelledby` on modals; add `aria-label` on icon-only buttons, search inputs, and buttons whose text hides below `640px`, `aria-pressed` on toggle chips, and `aria-current` on active nav tabs; add `aria-hidden="true"` on decorative icon SVGs; call `.focus()` synchronously after unhiding and restore focus to the actual opening trigger on close. Verify `navigator.clipboard.writeText` resolves before showing `Copied`, and persist `Copied` state until selection changes without `setTimeout`.
- On SQL/DB/API views: key diffs by `item.id` with valid engine semantics, never invent `Index Only Scan` on `UPDATE`, never emit MySQL `USE INDEX` in PostgreSQL, preserve `SERIALIZABLE` and `acks=all`, filter `Errors` strictly on `item.isError`, and stack diffs behind `Before / After` tabs below `1536px` using `whitespace-pre overflow-x-auto` instead of `break-all`.
- Compute `Showing X / Y - Scroll` or `X / Y - Scroll` dynamically from `filtered.length` and measured visible row counts instead of hardcoding strings; keep every metric, uniform slider export, decode frame timestamp, and SNR curve mathematically consistent and live; delete any unused state set or dead chrome.
- Transitions use `120ms cubic-bezier(0.2, 0, 0, 1)`; `100ms` `scale(0.98)` on compact buttons only.
- Pre-signoff audit gate: require `stitch`, `1280`, and `390` PNG captures on disk, assert `colorScheme === "dark"`, zero `Material+Symbols+Outlined`, zero `overflowCount > 0` on canvas wrappers, effective rendered font size `>= 11px` including `transform: scale()` containers, pinned rail/footer bottoms `<= viewport.height`, active-window live states, handle hit-testing, and mobile-to-desktop resize.

## 6. Pre-Output Check

- Confirm `<style id="css-firewall">` verbatim, `color-scheme: dark`, `tabular-nums slashed-zero`, `sub11=0` including SVG, zero serif fallback, zero `blur`, zero `overflow: hidden` on `html`/`body`.
- Confirm zero banned names, zero parens/em-en dashes/`->`/`ACTIVE`/`Connected`, zero raw `<select>`, zero nested `border` inside panes or `.overlay`, zero `setTimeout`, zero `material-symbols-outlined`.
- Confirm single-row `h-11` mobile header, visible `bottom-0` tab bar, `lg:flex`/`lg:block` resize safety, zero horizontal document overflow at `390px`, and 100% live wired JS controls.
