# Yoga Design System - Dark Software Spec

> Dark-only, high-precision software design system for tools, creative workstations, spatial consoles, developer IDEs, and production web or mobile apps. Built around domain-native instruments, machined slate-ink tonal layers, steel-blue signal accents, slashed-zero mono telemetry, and zero AI-template repetition.

**Mode:** dark-only. Do not generate light mode, warm-paper sheets, print memos, slide decks, or theme toggles unless explicitly requested by the user.

## Core Rules

- **Domain-native primary artifact:** at least 50% of the viewport must be the working tool itself, never generic KPI cards stacked over a bar chart.
- **Zero recipe repetition:** pick a distinct shell geometry per software category. Never repeat one `top bar + KPI box + CTA card + table` template across unrelated apps.
- **Full-bleed workspace:** desktop software spans edge-to-edge separated by `1px` `rgba(255,255,255,0.09)` hairlines rather than floating boxes inside empty margins.
- **Inline `<svg>` icons only:** draw crisp `16x16` `stroke="currentColor"` domain icons and one custom `16x16` product brand mark. Never render `material-symbols-outlined` ligatures in `<body>`, even if Stitch injects a Material Symbols link into `<head>`.
- **Bypass broken token aliases:** Stitch injects its own `<head>` config where `active` may equal `raised` `#21212c` and `rounded-full` may collapse to `0.75rem`. Use exact hex values or CSS custom properties for `--bg-active` `#2a2a38`, and use explicit arbitrary radii `rounded-[2px]`, `rounded-[4px]`, `rounded-[6px]`, `rounded-[8px]`, `rounded-[12px]`, `rounded-[9999px]`. Never write `rounded DEFAULT` or `rounded lg`.

## Required `<style>` Block

Paste this minimal `<style>` block verbatim. Never set `overflow: hidden` on `html` or `body` in CSS, never use `backdrop-blur-*` Tailwind classes, and never set `user-select: none` on `*`. This CSS firewall overrides Stitch's injected `tailwind.config` font collapse, `10px` cap utilities, and blur overlays automatically.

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
  --stone: #b0afa6;
  --stone-fg: #101015;
  --ok: #86bf96;
  --ok-bg: rgba(134, 191, 150, 0.13);
  --warn: #ddb978;
  --warn-bg: rgba(221, 185, 120, 0.13);
  --err: #e28d82;
  --err-bg: rgba(226, 141, 130, 0.14);
  --led-off: #1f1f29;
  --inset-sheen: inset 0 1px 0 rgba(255, 255, 255, 0.05);
}
body, button, input, select, textarea, h1, h2, h3, h4,
.font-sans, [class*="font-body"], [class*="font-headline"], [class*="font-label"] {
  font-family: "IBM Plex Sans", system-ui, sans-serif !important;
}
body {
  background-color: var(--bg-canvas);
  color: var(--fg);
}
.mono, code, pre, kbd, [class*="font-mono"] {
  font-family: "IBM Plex Mono", ui-monospace, Menlo, monospace !important;
  font-variant-numeric: tabular-nums slashed-zero !important;
}
[class*="text-label-caps"] {
  font-size: 11px !important;
}
.overlay, [class*="backdrop-blur"] {
  backdrop-filter: none !important;
  -webkit-backdrop-filter: none !important;
}
.keycap {
  font-family: "IBM Plex Mono", ui-monospace, Menlo, monospace;
  font-variant-numeric: tabular-nums slashed-zero;
  font-size: 11px;
  line-height: 1;
  height: 20px;
  display: inline-flex;
  align-items: center;
  padding: 0 5px;
  border-radius: 4px;
  background-color: var(--bg-active);
  border: 1px solid var(--border-strong);
  color: var(--fg-muted);
}
.overlay {
  background-color: rgba(25, 25, 34, 0.96);
  border: 1px solid var(--border);
  border-radius: 12px;
  box-shadow: 0 16px 32px -12px rgba(0, 0, 0, 0.72);
}
.range-h {
  -webkit-appearance: none;
  appearance: none;
  height: 4px;
  border-radius: 2px;
  background: linear-gradient(to right, var(--signal) var(--pct, 50%), var(--bg-active) var(--pct, 50%));
  cursor: pointer;
}
.range-h::-moz-range-track {
  height: 4px;
  border-radius: 2px;
  background: linear-gradient(to right, var(--signal) var(--pct, 50%), var(--bg-active) var(--pct, 50%));
}
.range-h::-webkit-slider-thumb {
  -webkit-appearance: none;
  width: 12px;
  height: 12px;
  border-radius: 9999px;
  background: var(--fg);
  border: 1px solid var(--border-strong);
}
.range-h::-moz-range-thumb {
  width: 12px;
  height: 12px;
  border-radius: 9999px;
  background: var(--fg);
  border: 1px solid var(--border-strong);
}
.fader-v {
  -webkit-appearance: none;
  appearance: none;
  writing-mode: vertical-lr;
  direction: rtl;
  background: transparent;
  cursor: pointer;
}
.fader-v::-webkit-slider-runnable-track {
  width: 4px;
  border-radius: 2px;
  background: linear-gradient(to top, var(--signal) var(--pct, 75%), var(--bg-active) var(--pct, 75%));
}
.fader-v::-moz-range-track {
  width: 4px;
  border-radius: 2px;
  background: linear-gradient(to top, var(--signal) var(--pct, 75%), var(--bg-active) var(--pct, 75%));
}
.fader-v::-webkit-slider-thumb {
  -webkit-appearance: none;
  width: 18px;
  height: 10px;
  margin-left: -7px;
  border-radius: 2px;
  background: var(--fg);
  border: 1px solid var(--border-strong);
}
.fader-v::-moz-range-thumb {
  width: 18px;
  height: 10px;
  border-radius: 2px;
  background: var(--fg);
  border: 1px solid var(--border-strong);
}
```

## Tokens - Dark Tonal Palette

Use muted anodized steel blue `#93add4` / `#506384` as the sole signal accent. Never invent neon cyan `#38bdf8`, electric sky blue, pitch black `#000000`, or cool `#0f1418` teal-slate surfaces.

| Level | Token | Value | Role |
|---|---|---|---|
| 0 | `--bg-abyss` | `#0b0b0f` | Recessed canvases, map water, timeline wells, code gutters |
| 1 | `--bg-canvas` | `#101015` | Primary viewport and main pane base |
| 2 | `--bg-rail` | `#14141b` | Docked sidebars, track headers, file trees, transport decks |
| 3 | `--bg-panel` | `#191922` | Inspector groups, docked modules, table containers |
| 4 | `--bg-raised` | `#21212c` | Hover rows, active tabs, selected spans |
| 5 | `--bg-active` | `#2a2a38` | Pressed controls, focused tree rows, active keycaps |
| LED | `--led-off` | `#1f1f29` | Unlit VU meter segment inside `#0b0b0f` well |

| Token | Value | Role |
|---|---|---|
| `--border` | `rgba(255, 255, 255, 0.09)` | Structural `1px` pane splits and outer overlays |
| `--border-subtle` | `rgba(255, 255, 255, 0.05)` | Internal row dividers, ruler ticks, table hairlines |
| `--border-strong` | `rgba(255, 255, 255, 0.16)` | Active input outlines, focused controls, keycaps |
| `--fg` | `#ecece6` | Primary crisp text, active labels, headlines |
| `--fg-muted` | `#9ea1ad` | Secondary metadata, inactive nav items, table headers |
| `--fg-subtle` | `#8d92a2` | Timestamps and rulers; `5.12:1` on `--bg-raised`, `4.57:1` on `--bg-active` |
| `--signal` | `#93add4` | Playheads, selected route lines, focus rings, active series |
| `--signal-solid` | `#506384` | Solid Steel Blue focal surface paired with `#f4f5f7` text |
| `--signal-soft` | `rgba(147, 173, 212, 0.14)` | Selected row, active nav fill, subtle range band |
| `--stone` | `#b0afa6` | Optional matte Warm Stone surface paired with `#101015` ink |
| `--ok` | `#86bf96` | Success LEDs, diff additions, healthy metrics |
| `--ok-bg` | `rgba(134, 191, 150, 0.13)` | Borderless positive tint, diff `+` gutter |
| `--warn` | `#ddb978` | Caution LEDs, expiring items, delayed vessels |
| `--warn-bg` | `rgba(221, 185, 120, 0.13)` | Borderless caution tint |
| `--err` | `#e28d82` | Error LEDs, slow/failed spans, diff deletions, record arm |
| `--err-bg` | `rgba(226, 141, 130, 0.14)` | Borderless error tint, diff `-` gutter |
| `--track-1` | `#93add4` | Steel Blue track tint |
| `--track-2` | `#86bf96` | Sage track tint |
| `--track-3` | `#ddb978` | Amber track tint |
| `--track-4` | `#c49ba6` | Muted Rose track tint |
| `--track-5` | `#9aa4b2` | Slate track tint |
| `--track-6` | `#b0afa6` | Stone track tint |

Cycle `--track-1` through `--track-6` as reusable palette tints, not a 6-row cap. Render `8` to `14` realistic rows, tracks, spans, or vessels so panes fill at least `75%` height.

## Copy-Paste Shell Skeletons - Zero Wrapper Bugs

Pick the matching shell skeleton below. **Never wrap toggled mobile panes inside an intermediate `flex-1` div**, never pair `flex-1` with percentage widths like `lg:w-[58%]`, and always use CSS Grid on desktop with flat sibling panes.

### Shell A - Workstation / DAW / Timeline + Bottom Dock

```html
<body class="min-h-screen lg:h-screen lg:overflow-hidden flex flex-col bg-[#101015] text-[#ecece6]">
  <header class="h-11 px-3 flex items-center justify-between gap-2 bg-[#14141b] border-b border-white/[0.09] shrink-0">
    <!-- Single-row mobile header: brand mark + primary action only on < sm; hide subtitles, BPM pills, and secondary time via hidden sm:flex -->
  </header>
  <main class="flex-1 flex flex-col min-h-0 min-w-0 pb-11 lg:pb-0 lg:grid lg:grid-rows-[minmax(0,1fr)_268px] lg:grid-cols-[minmax(0,1fr)_340px]">
    <section id="pane-timeline" class="flex flex-col flex-1 min-h-0 min-w-0 lg:col-span-2 lg:border-b border-white/[0.09]"></section>
    <section id="pane-mixer" class="hidden lg:flex flex-col flex-1 min-h-0 min-w-0 lg:border-r border-white/[0.09]"></section>
    <section id="pane-eq" class="hidden lg:flex flex-col flex-1 min-h-0 min-w-0 bg-[#14141b]"></section>
  </main>
  <nav class="lg:hidden fixed bottom-0 inset-x-0 h-11 z-40 grid grid-cols-3 bg-[#14141b] border-t border-white/[0.09]">
    <!-- 3 tab buttons calling setMobileTab('pane-timeline', ['pane-timeline','pane-mixer','pane-eq']) -->
  </nav>
</body>
```

Always match `lg:hidden` nav with `hidden lg:flex` panes, never `md:flex`, so `768px` to `1023px` tablets never stack panes while hiding tabs.

### Shell B - Spatial / Fleet / Full-Bleed Map Console

```html
<body class="min-h-screen lg:h-screen lg:overflow-hidden flex flex-col bg-[#101015] text-[#ecece6]">
  <header class="h-11 px-3 flex items-center justify-between gap-2 bg-[#14141b] border-b border-white/[0.09] shrink-0"></header>
  <main class="relative flex-1 flex flex-col min-h-0 min-w-0 pb-11 lg:pb-0 lg:block">
    <section id="pane-map" class="relative flex flex-col flex-1 min-h-[calc(100dvh-88px)] lg:min-h-0 lg:h-full bg-[#0b0b0f]">
      <svg id="harbor-svg" class="w-full h-full flex-1 block" preserveAspectRatio="xMidYMid meet"></svg>
      <div class="absolute bottom-[60px] lg:bottom-4 left-1/2 -translate-x-1/2 flex items-center gap-1 overlay p-1"></div>
    </section>
    <aside id="pane-queue" class="hidden lg:flex flex-col lg:absolute lg:top-3 lg:left-3 lg:w-[260px] lg:max-h-[340px] overlay z-20"></aside>
    <aside id="pane-manifest" class="hidden lg:flex flex-col lg:absolute lg:bottom-3 lg:right-3 lg:w-[264px] lg:max-h-[320px] overlay z-20"></aside>
    <aside id="pane-tide" class="hidden lg:flex flex-col lg:absolute lg:top-3 lg:right-3 lg:w-[264px] overlay z-20"></aside>
  </main>
  <nav class="lg:hidden fixed bottom-0 inset-x-0 h-11 z-40 grid grid-cols-4 bg-[#14141b] border-t border-white/[0.09]">
    <!-- 4 tabs: Map, Queue, Manifest, Tide so telemetry is always reachable on 390px -->
  </nav>
</body>
```

Hard spatial budget at `1280x800`: floating corner cards stay `<= 264px` wide and `<= 340px` tall so at least `55%` of the harbor center width stays completely open. Fit **every** pier, vessel, and compass rose strictly inside the unoccluded central rectangle `x: 290..990, y: 20..700`.

### Shell C - DevTool / IDE / Activity Rail + Waterfall + Split Bottom

```html
<body class="min-h-screen lg:h-screen lg:overflow-hidden flex flex-col bg-[#101015] text-[#ecece6]">
  <header class="h-11 px-3 flex items-center justify-between gap-2 bg-[#14141b] border-b border-white/[0.09] shrink-0"></header>
  <div class="flex-1 flex min-h-0 min-w-0">
    <aside class="hidden lg:flex flex-col w-11 shrink-0 bg-[#14141b] border-r border-white/[0.09]"></aside>
    <main class="flex-1 flex flex-col min-h-0 min-w-0 pb-11 lg:pb-0 lg:grid lg:grid-rows-[minmax(240px,44%)_minmax(0,1fr)] lg:grid-cols-[minmax(0,58fr)_minmax(0,42fr)]">
      <section id="pane-waterfall" class="flex flex-col flex-1 min-h-0 min-w-0 lg:col-span-2 lg:border-b border-white/[0.09]">
        <!-- Pane header MUST use min-h-8 h-auto py-1 flex-wrap gap-2 overflow-hidden with hidden sm:flex on legends -->
      </section>
      <section id="pane-diff" class="hidden lg:flex flex-col flex-1 min-h-0 min-w-0 lg:border-r border-white/[0.09]"></section>
      <section id="pane-inspector" class="hidden lg:flex flex-col flex-1 min-h-0 min-w-0 bg-[#14141b]"></section>
    </main>
  </div>
  <footer class="hidden lg:flex h-6 px-3 items-center justify-between bg-[#14141b] border-t border-white/[0.09] shrink-0"></footer>
  <nav class="lg:hidden fixed bottom-0 inset-x-0 h-11 z-40 grid grid-cols-3 bg-[#14141b] border-t border-white/[0.09]"></nav>
</body>
```

### Mandatory `setMobileTab` Pattern

Always swap `hidden` with `flex` together alongside `lg:flex` so revealed panes never collapse to `display: block`:

```js
function setMobileTab(activeId, allIds) {
  for (const id of allIds) {
    const el = document.getElementById(id);
    if (!el) continue;
    const isActive = id === activeId;
    el.classList.toggle('hidden', !isActive);
    el.classList.toggle('flex', isActive);
  }
}
```

For Production Workspace / CRM / Finance apps without specialized canvas splits, use a `220px` `hidden lg:flex` left rail, `48px` breadcrumb bar with one `Cmd+K` search, and sortable `10` to `12` row table with pagination. For Mobile Utility apps, use a compact date header, scrollable domain feed, and `max 5` tab bar with `pb-16`.

## Copy-Paste JS Math & Safety Helpers

Never improvise math curves, waveforms, or unescaped HTML. Reuse these exact helper patterns:

```js
const escapeHtml = s => String(s).replace(/[&<>"']/g, c => ({ '&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;' }[c]));

function setRangePct(el) {
  const min = parseFloat(el.min || 0), max = parseFloat(el.max || 100), val = parseFloat(el.value || 0);
  const pct = max === min ? 0 : ((val - min) / (max - min)) * 100;
  el.style.setProperty('--pct', `${pct.toFixed(1)}%`);
}

function freqToX(freq, width, fMin = 20, fMax = 20000) {
  return width * Math.log(freq / fMin) / Math.log(fMax / fMin);
}

function eqResponseDb(freq, bands) {
  return bands.reduce((sum, b) => {
    const oct = Math.log2(freq / b.freq);
    if (b.type === 'lowshelf') return sum + b.gain * (0.5 - 0.5 * Math.tanh(oct * 1.4));
    if (b.type === 'highshelf') return sum + b.gain * (0.5 + 0.5 * Math.tanh(oct * 1.4));
    return sum + b.gain * Math.exp(-(oct * oct) / (2 * 0.45 * 0.45));
  }, 0);
}

function clampTraceCausality(spans) {
  // NEVER throw inside boot scripts: silently clamp child spans inside parent bounds.
  const byId = new Map(spans.map(s => [s.id, s]));
  for (const s of spans) {
    if (!s.parentId) continue;
    const p = byId.get(s.parentId);
    if (!p) continue;
    const pEnd = p.start + p.duration;
    if (s.start < p.start) s.start = p.start;
    if (s.start + s.duration > pEnd) s.duration = Math.max(0.1, +(pEnd - s.start).toFixed(1));
  }
}

function vuLevelForTrack(track, bar, playing, anySolo) {
  const inClip = track.clips.some(c => bar >= c.start && bar < c.end);
  if (!playing || track.muted || (anySolo && !track.solo) || !inClip) return 0;
  return Math.max(0, Math.min(1, track.gain * (0.45 + 0.55 * sampleAmp(track.kind, bar, track.id))));
}

function eqNodeCy(band, bands, height, dbRange = 18) {
  const db = eqResponseDb(band.freq, bands);
  return (height / 2) - (db / dbRange) * (height / 2);
}

const DIFF_BY_PROTOCOL = {
  DB: { copyLabel: 'Copy SQL', beforeTitle: 'Seq Scan', afterTitle: 'Index Only Scan' },
  REDIS: { copyLabel: 'Copy CLI', beforeTitle: 'Key Scan', afterTitle: 'Direct Key' },
  GRPC: { copyLabel: 'Copy grpcurl', beforeTitle: 'Unbounded', afterTitle: 'Deadline Set' },
  HTTP: { copyLabel: 'Copy cURL', beforeTitle: 'No Retry Cap', afterTitle: 'Pooled Keepalive' }
};

function sampleAmp(kind, t, seed) {
  const h = Math.abs(Math.sin(t * 127.1 + seed * 311.7) * 43758.5453) % 1;
  if (kind === 'kick') { const ph = (t * 4) % 1; return Math.exp(-ph * 9.5) * (0.65 + 0.35 * h); }
  if (kind === 'hat') { const ph = (t * 16) % 1; return ph < 0.28 ? Math.exp(-ph * 18) * (0.4 + 0.6 * h) : 0.04 * h; }
  if (kind === 'pad') return 0.48 + 0.22 * Math.sin(t * 6.283 + seed) + 0.1 * h;
  const gate = Math.sin(t * 9.5 + seed) > -0.15 ? 1 : 0.08;
  return gate * (0.3 + 0.65 * Math.abs(Math.sin(t * 31 + seed)) * (0.55 + 0.45 * h));
}
```

## Domain Craft Contracts

### Audio / Video Workstation

- **BPM bar-beat ruler:** compute ruler ticks, gridlines, and loop bracket from `bpm` and time signature beats, never arbitrary `20s` marks. Keep `#playhead` triangle cap outside `overflow-hidden`, wrap ruler labels inside `overflow-hidden` with right-aligned final tick so bar `16` never overflows `390px`, draw faint vertical bar gridlines inside lanes, and bind ruler scrubbing to `pointerdown`/`pointermove`.
- **Discrete clip waveforms:** draw multiple clips with silence gaps, concise clip name labels, outer peak envelope + denser inner RMS core using `sampleAmp(kind, t, seed)`, and triangular fades drawn as fixed-width non-stretched corner overlays instead of stretched `preserveAspectRatio="none"` polygons.
- **Visible stopped VU meters & true stereo Master:** render `24` discrete LED segments per side using `--led-off` `#1f1f29` inside `#0b0b0f` wells so unlit bars stay clearly visible when stopped. Show `L/R` and `0 / -6 / -12 / -inf dB` scale ticks. Drive every meter via `vuLevelForTrack` so stopped, muted, non-soloed, and empty-gap tracks read strictly `0`. Sum panned L/R track levels into Master instead of `masterLvl * 0.96`. Sync transport status LED color to playback state.
- **Faders, EQ & track density:** use native `<input type="range" class="fader-v">` and `.range-h` updated via `setRangePct(el)` on load and every `input` event, never raw `<div>` slider hacks. Spread mixer strips with `flex-1 min-w-[78px]` plus Master strip flush right. Use `h-14 lg:h-11` track lanes with `w-[140px] sm:w-[200px]` headers so all `8` tracks fill mobile cleanly and fit above the fold at `1280x800`. Stack EQ band cards with `grid-cols-2 lg:grid-cols-4`, initialize musical non-zero default gains, place vertical Hz gridlines using `freqToX(f, width)` with `11px` SVG `Hz` and `dB` axis labels, and plot EQ node `cy` with `eqNodeCy(band, bands, height)` so dots sit directly on the curve.
- **Consistency & targeted DOM:** match `<title>` track index and name to the real fixture array. Never paint healthy tracks with error red `--err`. Update classes/styles/SVG attributes in place instead of wiping `innerHTML` on click, and preserve loop bracket opacity when `state.isLooping` is toggled.

### Spatial / Fleet / Network Console

- **Disjoint water-only topology:** keep land fill `#1b1b24` distinct from `#0b0b0f` water using smooth curved coastline polygons with contour lines, depth soundings, and plain `<line>` gridlines rather than `<pattern>` tags. Transform lat/lon ticks alongside pan/zoom. Route dashed shipping lanes strictly through water connecting **every** pier. Orient gantry cranes upright perpendicular to quay water faces. Rotate vessel hulls along their pier/channel heading, keep selection rings clear of labels with `>= 20px` offset, and keep UTC cursor lines from cutting through bar text.
- **Formula tide curve:** generate curve points, `HW`/`LW` extrema labels, and live dot `(cx, cy)` from one cosine function `tideY(t)` so extrema timestamps match the curve peaks exactly.
- **Open berth slot & release flow:** start fixtures with **at least 1 free berth** plus a `Release` button on occupied berths. Sync dropdown trigger text with default selected berth and set `aria-expanded`. Close custom dropdowns on `Escape` and outside clicks. Assign incoming vessels unique computed anchorage grid positions so they never stack on one pixel when berths fill. Compute berth bar `left` and `width` from real `eta`/`etd` minutes rather than hardcoded percentages.
- **Mobile map parity:** use `preserveAspectRatio="xMidYMid meet"` with tight portrait `viewBox` reframing when `window.innerWidth < 640` so zero tall black voids appear above or below the map. Compute `Showing X / Y - Scroll` dynamically. Keep Tide accessible as tab 4 in the `grid-cols-4` mobile nav.

### DevTool / IDE / Trace Debugger

- **Causal spans & row fit:** call `clampTraceCausality(spans)` before render and **never throw** inside fixture validation so no span offset can ever brick boot rendering. Use `h-6` waterfall rows so all `10` spans fit cleanly at `1280x800`. Cap mobile left tree column at `w-[136px] sm:w-[220px]` inside `overflow-x-auto min-w-[680px]`. Show concise operation names in left tree rows, tag Kafka/message spans properly instead of `gRPC`, reserve `--err` strictly for slow/failed spans, never paint `200 OK` root spans bright red, and keep `redis.set` writes distinct from cache-hit green.
- **Engine-accurate SQL & protocol-specific panels:** match query text, numbers, commas, and decimal precision verbatim across panes. Never write MySQL `USE INDEX` / `FORCE INDEX` inside PostgreSQL queries. Never add `LIMIT 1` without `ORDER BY`. Include `CREATE INDEX ... INCLUDE (...)` DDL for `Index Only Scan`. Never drop `serializable` isolation to `read_committed` on inventory or Kafka `acks=all` to `acks=1` on orders. Drive diff headers and copy labels strictly from `DIFF_BY_PROTOCOL[span.protocol]` rather than hardcoding `Seq Scan` / `Index Only Scan` on Redis, gRPC, or HTTP spans.
- **Rich diff density & shared filter state:** use `escapeHtml()` on every interpolated code line with independent old/new line numbers. Bind diff badges dynamically on span change, fill `#pane-diff` to `>= 70%` height with multi-line formatted code plus 5+ buffer/planning breakdown rows, and keep `#filter-chips` visible down to `lg:flex` rather than hiding at `xl:flex`. Extract one shared `applyFilter(f)` helper called by filter chips, `R` key, and footer button.
- **Live desktop rail & shortcuts:** bind click handlers on **every** desktop activity rail icon opening real Logs/Settings/Inspector views or focusing panes, bind every footer shortcut button, add `ArrowUp`/`ArrowDown` with `scrollIntoView` and `Enter` navigation inside `Cmd+K`, and wire `Enter` outside modals to jump/expand the active span.

## Typography, Borders, Silence & Motion

- **Scale & `11px` floor:** `11px` mono meta/ruler, `12px` label/code/table, `13px` body, `14px` panel title, `18px` section heading, `22px` metric, `clamp(24px, 5vw, 32px)` focal readout. Never emit `text-[9px]`, `text-[10px]`, or SVG `font-size="9"`/`"10"`; use `font-size="12"` minimum inside full-bleed map SVGs so `390px` labels stay legible. Apply `.mono` for `tabular-nums slashed-zero` on all numeric figures, IDs, clocks, dB, ports, and line numbers. Right-align numeric columns, left-align text columns, add `whitespace-nowrap` on IDs/dates/buttons, and `min-w-[180px]` on narrative columns.
- **Blunt border rule:** separate outer docked panes with single `1px` `border-white/[0.09]` divider lines. **Never put a `border` class on child cards, status chips, timeline wells, transport groups, EQ band cards, mixer readout boxes, or badges placed inside a bordered panel or `.overlay`.** Use borderless tonal contrast `bg-[#0b0b0f]`, `bg-[#14141b]`, or `bg-[#21212c]` instead.
- **Copy Silence Test:** zero filler subtitles, zero `ACTIVE` / `Loop Active` / `Online` / `Operational` / `Connected` / `Healthy` / `Live` vanity labels, zero `Slot verification ready` filler. Use terse labels like `LOOP ON` / `LOOP OFF`, `M`, `S`, `R`, `412ms`, `ETA 14:20`.
- **Strict ASCII punctuation:** zero em dashes, en dashes, emojis, ASCII `->` arrows, or parentheses anywhere in `<title>`, UI copy, filter counts, badges, or dynamic JS strings. Use plain ASCII `-` in `<title>` such as `SignalLab - Session` and `TraceDiff - Trace`, and two-column Before/After values instead of arrows.
- **Grounded names:** ban AI clichés like `Kestrel`, `Northstar`, `Vespera`, `Meridian`, `Halcyon`, `Helios`, `Nexus`, `Apex`, `Aether`, `Orion`, `Vanguard`, `Nebula`, `Elena Vance`, `M. Vance`, `S. Patel`, `A. Chen`.
- **Chrome, motion & accessibility:** flush nav underlines via `h-full flex items-center border-b-2`, never `pb-1`. Add `aria-label` on icon buttons, M/S/R toggles, faders, pan, and EQ sliders. Hide secondary toolbar pills, loop text, legend chips, and `Cmd+K` hints below `640px` using `hidden sm:flex`. Close modals on `Escape` and backdrop click with synchronous focus. Never use `setTimeout` to reset `Copied` labels. Transitions use `120ms cubic-bezier(0.2, 0, 0, 1)`; zero `backdrop-filter: blur()`, zero static shadows, zero raw native `<select>` / `type="number"` / `type="date"`, zero light mode, zero ASCII art, zero diagonal hatches, zero corner wireframes.

## Pre-Output Self-Check

Before finalizing HTML, verify every item holds:
1. `<title>` uses plain ASCII `-`, zero em/en dashes, zero parentheses, and matches fixture indices.
2. `<body>` uses `min-h-screen lg:h-screen lg:overflow-hidden` with zero `overflow: hidden` in CSS and zero intermediate `flex-1` wrapper hiding mobile siblings.
3. Zero `rounded DEFAULT` typos, zero `material-symbols-outlined` spans in `<body>`, zero child `border` classes inside `.overlay` or bordered panels, zero `flex-1` paired with `lg:w-[58%]`.
4. Top `<header>` stays single-row `h-11` on mobile with secondary telemetry hidden via `hidden sm:flex`, and inner pane headers use `min-h-8 h-auto py-1 flex-wrap gap-2 overflow-hidden` with `hidden sm:flex` on legends and `whitespace-nowrap shrink-0` buttons.
5. Every visible control, desktop rail icon, footer shortcut, and `<kbd>` hint runs real JS updating all dependent panes, with `escapeHtml()`, `setRangePct()`, `setMobileTab()`, `clampTraceCausality()` with zero `throw`, `DIFF_BY_PROTOCOL`, `vuLevelForTrack()`, `eqNodeCy()`, and CSS firewall overrides active.
