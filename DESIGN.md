# Yoga Design System - Dark Software Spec

Dark-only software design system. Never emit light mode, warm paper, theme toggles, generic KPI-card bento dashboards, or pitch black `#000000`. At least 50% of the viewport must be the live working instrument. Pick a distinct shell per domain.

## Rule 1 - Mandatory CSS Firewall

Paste this `<style>` block verbatim inside `<head>` so Stitch's injected `tailwind.config` cannot collapse fonts to serif, shrink labels below `11px`, blur overlays, or collapse `#2a2a38` active state. Never write `overflow: hidden` on `html`/`body` in CSS, never use `backdrop-blur-*`, and never use `user-select: none` on `*`.

```css
:root, html {
  color-scheme: dark;
  --bg-abyss: #0b0b0f; --bg-canvas: #101015; --bg-rail: #14141b;
  --bg-panel: #191922; --bg-raised: #21212c; --bg-active: #2a2a38;
  --border: rgba(255,255,255,0.09); --border-subtle: rgba(255,255,255,0.05); --border-strong: rgba(255,255,255,0.16);
  --fg: #ecece6; --fg-muted: #9ea1ad; --fg-subtle: #8d92a2;
  --signal: #93add4; --signal-solid: #506384; --signal-soft: rgba(147,173,212,0.14);
  --ok: #86bf96; --ok-bg: rgba(134,191,150,0.13);
  --warn: #ddb978; --warn-bg: rgba(221,185,120,0.13);
  --err: #e28d82; --err-bg: rgba(226,141,130,0.14);
  --led-off: #1f1f29;
  --track-1: #93add4; --track-2: #86bf96; --track-3: #ddb978;
  --track-4: #c49ba6; --track-5: #9aa4b2; --track-6: #b0afa6;
}
body, button, input, select, textarea, h1, h2, h3, h4,
.font-sans, [class*="font-body"], [class*="font-headline"], [class*="font-label"] {
  font-family: "IBM Plex Sans", system-ui, sans-serif !important;
}
body { background: var(--bg-canvas); color: var(--fg); }
.mono, code, pre, kbd, [class*="font-mono"] {
  font-family: "IBM Plex Mono", ui-monospace, Menlo, monospace !important;
  font-variant-numeric: tabular-nums slashed-zero !important;
}
[class*="text-label-caps"] { font-size: 11px !important; }
.overlay, [class*="backdrop-blur"] {
  background: rgba(25,25,34,0.96);
  border: 1px solid var(--border);
  border-radius: 12px;
  box-shadow: 0 16px 32px -12px rgba(0,0,0,0.72);
  backdrop-filter: none !important; -webkit-backdrop-filter: none !important;
}
```

## Rule 2 - Instant Ban List

Never emit ANY of these anywhere in HTML, SVG, `<title>`, CSS, or JS strings:
- Cliché names: `Kestrel`, `Northstar`, `Vespera`, `Meridian`, `Halcyon`, `Helios`, `Nexus`, `Apex`, `Aether`, `Orion`, `Vanguard`, `Nebula`, `Elena Vance`, `M. Vance`, `S. Patel`, `A. Chen`.
- Copy noise: em/en dashes, emojis, ASCII `->`, parentheses in UI or dynamic JS labels like `Tracks (8)` or `Before (Slow)`, `ACTIVE`/`Online`/`Live`/`Healthy`/`Operational`/`Connected` vanity text, or meta names like `Yoga Dark`.
- Broken markup: `material-symbols-outlined` in `<body>`, `rounded DEFAULT` typos, `font-headline-*` double-quoted multi-font arrays, `text-[9px]`/`text-[10px]`, SVG `font-size="9"`/`"10"`, `<pattern>` hatches, neon `#38bdf8`, `border` on ANY child inside `<header>`, `<section>`, `<aside>`, or `.overlay`, raw `<select>`/`type="number"`/`type="date"`, `setTimeout` label resets or focus hacks, `href="#"`, `pb-1` lifted nav underlines, or `throw` inside fixture checks.
- Icons & radii: draw inline `16x16` `stroke="currentColor"` SVGs and one custom `16x16` brand mark. Use explicit `rounded-[2px]`, `rounded-[4px]`, `rounded-[6px]`, `rounded-[8px]`, `rounded-[12px]`, `rounded-[9999px]`. Use tonal fills `#0b0b0f` / `#14141b` / `#21212c` instead of nested borders.

## Rule 3 - Flat CSS Grid Shells & Mobile 390px

Use `min-h-screen lg:h-screen lg:overflow-hidden flex flex-col` on `<body>`, single-row `h-11` `<header>` hiding subtitles/BPM/`<kbd>`/UTC seconds via `hidden sm:flex`, `min-h-8 h-auto py-1 flex-wrap gap-2 overflow-hidden` on inner pane headers, `hidden lg:flex` matched strictly to `lg:hidden` bottom nav, `flex-1` on every mobile tab pane, zero intermediate `flex-1` wrapper divs, and zero `flex-1` paired with `lg:w-[58%]`. Toggle panes with:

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

- **Shell A - Workstation / DAW / Timeline:** `<main class="flex-1 flex flex-col min-h-0 min-w-0 pb-11 lg:pb-0 lg:grid lg:grid-rows-[minmax(0,1fr)_268px] lg:grid-cols-[minmax(0,1fr)_340px]">` with direct siblings `#pane-timeline` `lg:col-span-2`, `#pane-mixer`, `#pane-eq`. Mobile nav `grid-cols-3`.
- **Shell B - Spatial / Map Console:** `<main class="relative flex-1 flex flex-col min-h-0 min-w-0 pb-11 lg:pb-0 lg:block">` with direct siblings `#pane-map` `relative flex-1 min-h-[calc(100dvh-88px)] lg:h-full`, `#pane-queue` `lg:top-3 lg:left-3 lg:w-[260px] lg:max-h-[340px]`, `#pane-manifest` `lg:bottom-3 lg:right-3 lg:w-[264px] lg:max-h-[320px]`, `#pane-tide` `lg:top-3 lg:right-3 lg:w-[264px]`. Zoom bar `bottom-[60px] lg:bottom-4`. Mobile nav `grid-cols-4` for `Map / Queue / Manifest / Tide`. Keep piers, vessels, and compass inside `x: 290..990, y: 20..700` at `1280x800`.
- **Shell C - DevTool / Trace IDE:** `<aside class="hidden lg:flex w-11 shrink-0">` beside `<main class="flex-1 flex flex-col min-h-0 min-w-0 pb-11 lg:pb-0 lg:grid lg:grid-rows-[minmax(240px,44%)_minmax(0,1fr)] lg:grid-cols-[minmax(0,58fr)_minmax(0,42fr)]">` with direct siblings `#pane-waterfall` `lg:col-span-2`, `#pane-diff`, `#pane-inspector`. Mobile nav `grid-cols-3`.
- **Shell D - Production Workspace / Table:** `hidden lg:flex w-[220px]` left rail, `h-12` breadcrumb with one `Cmd+K` search, sortable `10` to `12` row table with pagination.

## Rule 4 - Domain Craft & Exact JS Helpers

```js
const escapeHtml = s => String(s).replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
function setRangePct(el) {
  const min = +el.min || 0, max = +el.max || 100, val = +el.value || 0;
  el.style.setProperty('--pct', `${max === min ? 0 : (((val - min) / (max - min)) * 100).toFixed(1)}%`);
}
function clampTraceCausality(spans) {
  const byId = new Map(spans.map(s => [s.id, s]));
  for (const s of spans) {
    const p = s.parentId && byId.get(s.parentId);
    if (!p) continue;
    const pEnd = p.start + p.duration;
    if (s.start < p.start) s.start = p.start;
    if (s.start + s.duration > pEnd) s.duration = Math.max(0.1, +(pEnd - s.start).toFixed(1));
  }
}
const freqToX = (f, w, a = 20, b = 20000) => w * Math.log(f / a) / Math.log(b / a);
const eqDb = (f, bands) => bands.reduce((s, b) => {
  const oct = Math.log2(f / b.freq);
  if (b.type === 'lowshelf') return s + b.gain * (0.5 - 0.5 * Math.tanh(oct * 1.4));
  if (b.type === 'highshelf') return s + b.gain * (0.5 + 0.5 * Math.tanh(oct * 1.4));
  return s + b.gain * Math.exp(-(oct * oct) / 0.405);
}, 0);
```

- **Workstation / DAW:** match `<title>` track index/name to fixture. Put ruler + `8` `h-11` tracks inside `overflow-x-auto` with `min-w-[680px]` inner track and `sticky left-0` header; stack `M S R` below track name on `< sm`. Size clip waveform `viewBox` width proportional to bar count with `>= 12` samples per bar and distinct kick/hat/pad/vocal envelopes, fixed-width corner fade triangles, and `h-4` clip headers. Use native `<input type="range">` updated via `setRangePct` without destroying DOM mid-drag or painting Track 5 red with exact `--track-1..6` hexes. Render `24` visible `#1f1f29` stopped VU LEDs + `11px` `0 / -6 / -12 / -inf` ticks + `L/R`; gate meters by `playheadBar` inside clip regions and stopped/mute/solo; sum panned L/R into Master. Store `eqBands` per track, use `grid-cols-2` EQ cards inside `340px` pane, plot dots at `eqDb(b.freq, bands)` without `preserveAspectRatio="none"` warping circles. Never leave `rec: true` contradictory while stopped.
- **Spatial / Map:** extend smooth curved land polygons beyond `viewBox` edges; draw plain `<line>` grid, depth soundings, berth IDs on piers, and water-only lanes ending at pier faces. Offset vessel labels outward into open water perpendicular to quay with `>= 110px` neighbor clearance. On `< 640px`, set portrait `viewBox` with `height >= width * 1.4` and tick inset `>= 36px`. Start with `>= 1` free berth plus `Release` button. Pin anchorage vessels to stable `slotId` coordinates, capture pointer drag only after `> 4px`, compute berth bar `left`/`width` from `eta`/`etd`, put `ETA`/`ETD` clear of UTC cursor line, put space in `BERTH TIMELINE`, compute cosine tide rate and label all extrema, and compute `Showing X / Y - Scroll` dynamically.
- **DevTool / Trace IDE:** call `clampTraceCausality` with zero `throw` and verify fixtures so `child.start < parent.end` and sibling DB queries never nest inside SQL spans. Render ruler ticks at `position: absolute; left: (t/total)*100%` sharing exact `pr-[64px]` bar reserve. Keep `sticky left-0` name column on mobile with `h-9 lg:h-6` rows. Stack diff panels vertically below `1536px` using `whitespace-pre overflow-x-auto` with `2xl:grid-cols-2` only on wide screens, never `break-all`. Key diff/inspector views by `span.id` injecting live `span.durationMs` and `escapeHtml()`. Keep `SERIALIZABLE` in Before/After, forbid MySQL `USE INDEX`, include `CREATE INDEX ... INCLUDE (...)` DDL for `Index Only Scan`, filter `errors` strictly on `s.isError`, tag Kafka properly, show formatted JSON in `#inspector-content`, sync static HTML fallback text to fixtures, route chips/`R`/footer through one `applyFilter(f)`, and **never declare unused state sets like `collapsedIds` without reading them in render**.

## Pre-Output Check

Verify: dark-only + Firewall `<style>` intact; zero banned names/parens/dashes/`->`/`rounded DEFAULT`/`material-symbols`; zero `border` inside bordered panes; `sub11=0` incl. SVG; single-row mobile `h-11` header + visible `fixed bottom-0` nav; zero dead rail/nav/footer controls or `setTimeout`; real JS coherence across every pane.
