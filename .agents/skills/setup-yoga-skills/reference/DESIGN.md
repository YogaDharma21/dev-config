# Yoga Design System - Dark Software Spec

> Dark-only, high-precision software design system for tools, creative workstations, spatial consoles, developer IDEs, and production web or mobile apps. Built around domain-native instruments, machined slate-ink tonal layers, steel-blue signal accents, slashed-zero mono telemetry, and zero AI-template repetition.

**Mode:** dark-only. Do not generate light mode, warm-paper sheets, print memos, slide decks, or theme toggles unless explicitly requested by the user.

## Core Philosophy - Break the Template

Every screen must look like a real, flagship, human-engineered piece of software built specifically for its domain, never an AI-generated bento dashboard.

- **Domain-native primary artifact:** at least 50% of the viewport must be the actual working tool for the subject, never generic KPI cards stacked over a bar chart and table.
- **Zero recipe repetition:** never default to repeating a single layout formula such as `top bar -> telemetry strip -> blue hero box + warm stone CTA -> bar chart -> table` across unrelated apps. Only use a `--pigment` or `--stone` focal block when the specific workflow genuinely calls for one.
- **Full-bleed workspace architecture:** desktop software spans edge-to-edge using split panes, rails, docked inspectors, timelines, canvases, or command bars separated by `1px` structural hairlines rather than floating boxes centered inside empty margins.
- **Creative signature:** commit to one unmistakable craft detail per app such as a precision SVG waveform timeline, an interactive vector route map, a nested flamegraph waterfall with code diff gutters, a hardware step/fader rail, or a crisp square-cell pixel matrix rendered in `0.40` to `1.0` `--signal` ink.

## Layout Archetypes by Software Type

Pick a genuinely distinct shell geometry per software category. Never reuse the same `top bar + 240px left rail + center + 320px right inspector` template across sibling products.

| Software Type | Distinct Shell Geometry | Signature Instruments |
|---|---|---|
| Creative / Audio / Video Workstation | Compact top transport header, full-width multitrack timeline canvas, dockable **bottom** mixer rack with channel faders and EQ curve. Zero permanent dual sidebars. | Multi-clip SVG region blocks with silence gaps and fades, mirrored peak/RMS waveforms, bar-beat grid, loop bracket, `20` to `32` segment edge-to-edge VU meters, faders without `overflow-hidden` on thumbs, SVG EQ response curve |
| Spatial / Fleet / Network Ops | **100% edge-to-edge** full-bleed vector map canvas with **floating** compact corner panels and collapsible overlays. Zero permanent fixed sidebars slicing map width. | Smooth curved coastlines, depth soundings, compass rose, zoom controls, `preserveAspectRatio="xMidYMid meet"` padded viewBox, dashed geodesic lanes, non-overlapping directional markers, exact time-aligned sparkline, complete berth slot timeline |
| DevTool / IDE / Trace Debugger | Slim `44px` icon activity bar, horizontal split between full-width waterfall timeline above and side-by-side code/diff + inspector below, bottom status strip. | Nested `20px+` labeled span bars with vertical ms ruler gridlines, separate old/new diff line-number columns, `white-space: pre` code gutters, domain-accurate DB vs HTTP tags, `Copy SQL` for DB or `Copy cURL` for HTTP |
| Production Workspace / CRM / Finance | `220px` collapsible `hidden lg:flex` left rail, `48px` breadcrumb bar with `Cmd+K` search, split dense list + detail drawer. | Sortable `10` to `12` row tables with pagination, inline sparkbars, filter chips, keyboard navigation hints, compact urgency markers |
| Mobile Utility / Field App | Compact date/context header, scrollable domain feed, sticky bottom action or `max 5` tab bar with `pb-20` content clearance. | Touch-sized `44px` controls, swipeable `7-day` strip, live hardware counter/timer, compact `16px` to `24px` heatmap cells |

## Tokens - Dark Tonal Architecture

Layer surfaces intentionally using tonal depth rather than heavy outer shadows or repetitive bordered boxes. Never use pitch black `#000000`.

| Level | Token | Value | Role |
|---|---|---|---|
| 0 | `--bg-abyss` | `#0b0b0f` | Recessed canvases, map water, timeline wells, code gutters |
| 1 | `--bg-canvas` | `#101015` | Primary application viewport and main pane base |
| 2 | `--bg-rail` | `#14141b` | Docked sidebars, track headers, file trees, transport decks |
| 3 | `--bg-panel` | `#191922` | Cards, inspector groups, docked modules, table containers |
| 4 | `--bg-raised` | `#21212c` | Hover rows, active tabs, selected spans, floating popovers |
| 5 | `--bg-active` | `#2a2a38` | Pressed controls, focused tree rows, active keycaps |

### Borders, Text, and Hairlines

| Token | Value | Role |
|---|---|---|
| `--border` | `rgba(255, 255, 255, 0.09)` | Structural `1px` pane splits, bars, and outer panels |
| `--border-subtle` | `rgba(255, 255, 255, 0.05)` | Internal row dividers, ruler ticks, map gridlines, table cells |
| `--border-strong` | `rgba(255, 255, 255, 0.16)` | Active input outlines, focused control frames, keycaps |
| `--fg` | `#ecece6` | Primary crisp text, active labels, headlines |
| `--fg-muted` | `#9ea1ad` | Secondary metadata, inactive nav items, table headers |
| `--fg-subtle` | `#8d92a2` | Lowest-tier readable timestamps, ruler labels, placeholders; verified `5.12:1` on `--bg-raised` and `4.57:1` on `--bg-active` |
| `--inset-sheen` | `inset 0 1px 0 rgba(255, 255, 255, 0.05)` | Subtle machined top-edge highlight strictly on tactile buttons, active tabs, and hardware toggles |

All primary and secondary body text stays at or above `4.72:1` WCAG AA contrast against its backing surface.

### Signal Accent and Hardware LED Semantic Colors

Use color with surgical restraint like anodized metal and precision instrument LEDs. Never paint giant candy backgrounds or unprompted purple-blue gradients.

| Token | Value | Role |
|---|---|---|
| `--signal` | `#93add4` | Active playheads, selected route lines, peak ticks, focus rings, key active data series |
| `--signal-solid` | `#506384` | Solid Steel Blue focal surface when genuinely earned, paired with `#f4f5f7` text |
| `--signal-soft` | `rgba(147, 173, 212, 0.14)` | Selected table row, active nav fill, subtle range band |
| `--stone` | `#b0afa6` | Optional matte Warm Stone accent surface paired with `#101015` ink; never mandatory on every screen |
| `--ok` | `#86bf96` | Success states, diff additions, healthy LEDs, headroom |
| `--ok-bg` | `rgba(134, 191, 150, 0.13)` | Borderless positive tint, diff `+` gutter |
| `--warn` | `#ddb978` | Expiring items, latency warnings, caution LEDs, delayed vessels |
| `--warn-bg` | `rgba(221, 185, 120, 0.13)` | Borderless caution tint |
| `--err` | `#e28d82` | Errors, critical spans, diff deletions, overdue alerts, record LED |
| `--err-bg` | `rgba(226, 141, 130, 0.14)` | Borderless error tint, diff `-` gutter |
| `--track-1` | `#93add4` | Steel Blue series / track tint |
| `--track-2` | `#86bf96` | Sage series / track tint |
| `--track-3` | `#ddb978` | Amber series / track tint |
| `--track-4` | `#c49ba6` | Muted Rose series / track tint |
| `--track-5` | `#9aa4b2` | Slate series / track tint |
| `--track-6` | `#b0afa6` | Stone series / track tint |

Multi-track tools, flamegraphs, and spatial maps cycle `--track-1` through `--track-6` as **reusable palette colors, NOT a 6-row data cap**. Render realistic entity counts such as `8` to `14` rows, tracks, spans, or vessels so rails, timelines, and tables fill at least `75%` of their pane height with zero stranded lower voids.

## Typography and Precision Data

### Single-Name Font Tokens

Always declare each font family as a bare single name, either `IBM Plex Sans` or `IBM Plex Mono`, inside design-token manifests, and always include full multi-item fallback arrays in Tailwind config such as `["IBM Plex Sans", "system-ui", "sans-serif"]` and `["IBM Plex Mono", "ui-monospace", "Menlo", "monospace"]`. Never emit 1-item arrays lacking fallbacks or comma-joined quoted strings like `"IBM Plex Sans, sans-serif"`, which fall back to serif.

Emit each Google Fonts `<link>` tag exactly once in `<head>`, never duplicating icon font links or pasting unused Material Design 3 palette keys into Tailwind config.

Always set `font-family: "IBM Plex Sans", system-ui, sans-serif;` on `body` and `font-family: "IBM Plex Mono", ui-monospace, Menlo, monospace;` on `.mono` and numeric instruments.

### Scale and Floor

| Role | Family | Weight | Size | Line Height | Letter Spacing |
|---|---|---|---|---|---|
| Meta / Header / Ruler | `IBM Plex Mono` | 500 | 11px | 1.2 | `0.02em` |
| Label | `IBM Plex Sans` | 500 | 12px | 1.3 | `0em` |
| Code / Diff / Table | `IBM Plex Mono` | 400 | 12px | 1.45 | `0em` |
| Body / List Row | `IBM Plex Sans` | 400 | 13px | 1.4 | `0em` |
| Panel Title | `IBM Plex Sans` | 600 | 14px | 1.3 | `-0.015em` |
| Section Heading | `IBM Plex Sans` | 600 | 18px | 1.25 | `-0.02em` |
| Metric Readout | `IBM Plex Mono` | 600 | 22px | 1.15 | `-0.03em` |
| Focal Readout | `IBM Plex Mono` | 600 | 32px | 1.05 | `-0.04em` |

Apply `font-variant-numeric: tabular-nums slashed-zero` exclusively via CSS rules on `.mono` and numeric elements, NEVER inside a `letterSpacing` token string. Strict minimum font size is **`11px`**: never emit `text-[9px]`, `text-[10px]`, SVG `font-size="9"`, or SVG `font-size="10"` anywhere, including clip titles, M/S/R toggles, pan labels, EQ Hz ticks, timeline bars, or badge text. Size desktop focal readouts fluidly with CSS `clamp(24px, 5vw, 40px)` and `whitespace-nowrap`.

### Formatting Rules

- Right-align numeric columns and left-align text columns in every table.
- Apply `whitespace-nowrap` to IDs, callsigns, timestamps, timecodes, currency, percentages, and ratios.
- Give narrative/description columns `min-w-[180px]` so text never crushes into vertical 5-line strips.
- Keep decimals, units, and causality strictly consistent across EVERY pane: if the tree shows `840.0ms`, the waterfall must also show `840.0ms`; if SQL cost says `4,820.40`, every badge must say `4,820.40`; never show HTTP `504` / `Copy cURL` on a PostgreSQL port `5432` span or run downstream webhooks after a fatal timeout.
- Render code, SQL diffs, and JSON payloads with `white-space: pre` inside CSS grid columns for line numbers, diff sign, and code so colon spaces never collapse inside `display: flex` and wrapped lines align with hanging indents. Give deleted and added diff lines separate old and new line numbers instead of repeating the same number.
- Never use em dashes, en dashes, emojis, or parentheses in `<title>`, static UI prose, filter counts, badges, or dynamic JS data strings. Use plain ASCII hyphens and bare counts such as `Track 02 - Sub Bass`, `All 10`, `TRACKS 10`, `CENTER`, and `EXPLAIN ANALYZE`.

## Machined Micro-Craft

Details that separate real shipped software from AI mockups:

- **Bespoke brand mark:** draw one custom `16x16` inline SVG geometric mark per product such as a waveform bar, compass diamond, or split trace glyph. Ban the generic `8px blue dot + bold wordmark` placeholder across unrelated apps.
- **No duplicate controls or KPIs:** show each primary CTA such as `Replay` and each headline KPI such as `p99 412ms` exactly once per screen. Match every control label to rendered controls: if a header says `M / S / R`, render all three `M`, `S`, and `R` buttons.
- **Semantic inline SVG icons:** never map unrelated generic Material Symbol names such as `dock` phone-charger icons onto maritime piers, audio gear, or trace nodes. Draw crisp `16x16` `stroke="currentColor"` domain SVGs instead.
- **Hardware keycaps:** display terse keyboard shortcuts in `11px` mono chips such as `Cmd+K`, `Space`, `M`, `S`, `J/K`, `R` using `--bg-active`, `1px` `--border-strong`, `4px` radius, and `20px` height.
- **Tactile toggles & indicators:** compact `6px` circular LED dots for status using `--ok`, `--warn`, `--err`, or `--signal` paired with terse labels or abbreviations such as `M`, `S`, `412ms`, or `ETA 14:20` instead of verbose status pills.
- **Active edge markers:** mark the selected item with a sharp `2px` `--signal` left or bottom edge accent. Active horizontal nav underlines must sit flush on the header border using `h-full flex items-center`, never floated upward via `pb-1`.
- **Real data graphics - minimum craft bar:**
  - Audio/video tracks must draw **multiple distinct clip regions with silence gaps, vertical bar-beat gridlines inside lanes, shaded triangular fade-in/out envelope polygons rather than harsh slash lines, and mirrored peak/RMS waveforms**, never unbroken uniform sawtooth/sine zigzags. Loop mode must draw an explicit loop bracket on the ruler. Keep the playhead triangle cap outside any `overflow-hidden` container so it never clips.
  - Faders and sliders must **never** apply `overflow-hidden` to the outer track containing a protruding thumb; clip only the inner fill bar, render filled `--signal` progress tracks on both WebKit and Mozilla `::-moz-range-track`, show `0dB / -6dB / -12 / -inf` scale ticks, include a dedicated Master strip, and remove `shadow-sm` from thumbs. Stereo VU meters must fill edge-to-edge proportionally with `20` to `32` discrete LED segments matching live dB, zeroed when muted and silenced on non-soloed tracks during solo.
  - EQ panels must draw an inline SVG frequency-response curve aligned to real `11px` Hz ticks that updates dynamically when sliders move.
  - Spatial maps must use `preserveAspectRatio="xMidYMid meet"` with **viewBox coordinates padded strictly outside floating corner panel footprints at `1280x720`** so compass roses, depth soundings, breakwaters, and callsigns never hide behind overlays. Draw curved coastlines, bathymetry contours, depth soundings matching vessel drafts, quay aprons with gantry-shaped crane SVGs instead of `+` crosshairs, shipping lanes connected to **every** active terminal including Terminal 2, zoom plus pointer-drag pan controls, full-opacity `1.0` contrast on colored timeline bars, no double-booked pilots, and tide curve markers computed from exact clock fraction `(t - tStart) / (tEnd - tStart) * width` matching `RISING` or `FALLING` curve slope.
  - Waterfall/trace timelines must draw vertical ruler gridlines down through the spans, give labeled span bars at least `20px` height with zero truncated text redundant to the left label, enforce sequential timestamp containment, maintain valid database engine semantics without inventing planner cost drops from `SKIP LOCKED`, and fill lower diff/inspector panes with meaningful plan or buffer summary rows rather than 40% empty voids.
- **Interactive state parity & live wiring:** every visible button, tab, rail icon, fader, pan knob, scrubber, filter, and advertised keycap must have a live JS handler that mutates state across ALL dependent panes. Never ship fake `setTimeout` label resets, dead `href="#"` links, or unimplemented advertised shortcuts; omit controls you do not wire. Consistent numeric decimals and commas must match across waterfall, tree, badges, diff, and JSON payload.
- **Subtle pixel-halftone art:** allowed strictly when purposeful, such as a compact brand mark, empty-state glyph, or hardware grille accent built from square `2px`-radius micro-cells at `0.40` to `1.0` opacity in `--signal` or `--fg`.
- **Custom controls only:** set `color-scheme: dark` on `:root` and `html`. Replace raw native `<select>` popups, `<input type="number">` white spinners, raw `<input type="date">` browser popups, and unfilled range tracks with styled `.overlay` popovers, `inputmode="decimal"` fields, and custom `appearance: none` sliders with filled `--signal` progress segments.

## Copy Silence Test and Grounded Naming

- If a title, icon, metric, or keycap communicates meaning, delete the helper subtitle or description sentence.
- Zero vanity status pills such as `Active`, `Online`, `Operational`, `Healthy`, `Live`, or `Normal`. Reserve borderless `--err-bg`, `--warn-bg`, and `--ok-bg` chips strictly for actionable urgency or diff/severity states.
- **Grounded names only - anti-AI cliché ban:** never invent generic AI-template names such as `Kestrel`, `Northstar`, `Vespera`, `Meridian`, `Halcyon`, `Helios`, `Nexus`, `Apex`, `Aether`, `Orion`, `Vanguard`, `Nebula`, `Elena Vance`, `M. Vance`, `S. Patel`, or `A. Chen`. Use realistic, domain-authentic names such as `MV Nordic Tern`, `Pier 14`, `D. Kowalski`, `H. Takahashi`, `R. Okafor`, `T. Lindholm`, `pg-eu-west`, `checkout-svc`, or `Analog Rhodes`.

## Shapes, Nesting, Elevation, and Motion

- **Concentric radii:** `2px` pixel cells, meter bars, and span ticks; `4px` cards, panes, keycaps, tracks, and inner controls; `6px` outer modules and drawers; `8px` buttons, inputs, and segmented controls; `12px` floating dialogs/popovers only; `9999px` LED dots and circular knobs/avatars.
- **Pane splitting over nested cards:** separate docked regions with single `1px` `--border` divider lines directly on the canvas as split panes, NOT bordered cards stacked inside bordered panels inside bordered outer wrappers. Inside cards or panels, use borderless `--bg-abyss` / `--bg-panel` / `--*-bg` tonal fills on tags, slider boxes, timeline bars, and diff chips. Max **one border layer** on any visible container.
- **Shadows & Opaque Overlays:** `none` on every static panel, bar, track, fader thumb, and rail. Floating `.overlay` panels must use crisp opaque `rgba(25, 25, 34, 0.96)` or `--bg-panel` with `0 16px 32px -12px rgba(0, 0, 0, 0.72)` and **ZERO `backdrop-filter: blur()`** glassmorphism.
- **Mechanical motion:** `120ms cubic-bezier(0.2, 0, 0, 1)` on color, background, and border transitions; `100ms` `scale(0.98)` only on compact hardware buttons/toggles; zero bouncy springs or `duration-300` transitions.

## Responsive Mechanics - Mobile 390px Architecture

- **Scroll safety:** set `min-h-screen lg:h-screen lg:overflow-hidden` on `body`, never unconditional `h-screen overflow-hidden`, so mobile content never clips below the fold.
- **Single-pane mobile mode below `1024px`:** multi-pane desktop tools must present a compact `44px`-tap-target mobile tab switcher so only **one primary pane** fills `390px` width at a time:
  - DAW / workstation: switch between `Timeline`, `Mixer`, and `EQ` so track lanes and `8` channel strips never crush together.
  - Spatial map console: switch between `Map`, `Queue`, and `Manifest` so two `fixed bottom-4` cards never collide and cover each other.
  - IDE / debugger: switch between `Waterfall`, `Diff`, and `Inspector` so bars, SQL diff, and JSON payload each get full width.
- **Flexible headers:** use `min-h-9 h-auto py-1.5 flex-wrap` instead of fixed `h-9` on panel headers so wrapped titles never burst vertically out of bars. Hide secondary telemetry pills and desktop shortcut keycaps like `Cmd+K` below `640px` using `hidden sm:flex` so mobile titles never clip or overlap buttons.
- **Guarded horizontal scroll:** wrap wide horizontal timelines, multitrack lanes, waterfalls, and code diffs inside `overflow-x-auto` containers with explicit `min-w-[680px]` inner tracks so rulers, timestamps, and bars never smear on `390px`. Never apply unguarded fixed grid widths such as `w-56`, `w-[340px]`, or `grid-cols-[260px_1fr_76px]` directly inside a narrow flex row without `overflow-x-auto`.
- **Keep playheads and rulers aligned:** never hide a vertical playhead line with `hidden md:block` while leaving its ruler marker visible; keep both inside the single scrollable timeline wrapper.
- **Portrait-safe maps:** on `< 640px`, reframe the SVG `viewBox` cleanly around the active sector or selected vessel rather than shrinking a `16:9` chart into a tiny unreadable ribbon.
- **Scrollable queue cues:** when a list clips below `max-h`, render a bottom gradient fade or crisp count readout such as `Showing 5 / 10 - Scroll`.

## Banned Patterns

- Light mode, warm-paper `#f1f0eb` backgrounds, print layouts, fake document headers, or theme toggle buttons unless explicitly asked.
- Repeating the same `blue KPI card + warm stone CTA + bar chart` template across unrelated software products.
- Rounded floating centered pill docks, glassmorphism blur cards, neon cyan/magenta/purple-blue gradients, glossy 3D blobs, or fake phone/laptop bezels.
- ASCII art, box-drawing wireframes, diagonal hatch fills, striped SVG patterns, or decorative corner wireframe arcs/crosshairs on panels.
- Nested 4-sided borders on calendar cells, table rows, or status chips inside bordered cards.
- Raw native OS `<select>`, `type="number"` spinner boxes, `type="date"` icons, or unfilled range slider tracks.
- Cliché AI names, generic `8px blue dot + wordmark` marks, filler subtitles, empty placeholder boxes, duplicate primary CTAs or KPI readouts, text below `11px`, emojis, `<title>` or label em/en dashes, count or notation parentheses like `All (6)`, `TRACKS (6)`, `CENTER (C)`, or `EXPLAIN (ANALYZE, BUFFERS)`, `ACTIVE` EQ badges, ASCII `->` arrows, and domain-wrong actions like `Copy cURL` on database spans.
- Uniform repeating sawtooth/sine waveforms without clips or silence gaps, `preserveAspectRatio="slice"` maps that chop labels, `backdrop-filter: blur()` glassmorphism overlays, `overflow-hidden` clipping protruding fader thumbs or playhead caps, `display: flex` collapsing spaces in JSON/code lines, duplicate `<link>` stylesheet tags, unused Material Design 3 token bloat, 1-item font arrays missing fallbacks, invalid `letterSpacing` strings, `href="#"` dead stubs, and fake `setTimeout` action labels.
- Sub-floor text `text-[9px]`, `text-[10px]`, `font-size="9"`, or `font-size="10"`, unconditional `h-screen overflow-hidden` on `body`, fixed `h-9` headers that burst on wrap, colliding `fixed bottom-4` mobile overlays, and unguarded `w-56` / `w-[340px]` / `grid-cols-[260px_1fr_76px]` widths on `390px`.

## Quick Start - CSS Custom Properties

```css
:root {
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
  --track-1: #93add4;
  --track-2: #86bf96;
  --track-3: #ddb978;
  --track-4: #c49ba6;
  --track-5: #9aa4b2;
  --track-6: #b0afa6;
  --inset-sheen: inset 0 1px 0 rgba(255, 255, 255, 0.05);
  --radius-xs: 2px;
  --radius-sm: 4px;
  --radius-md: 6px;
  --radius-btn: 8px;
  --radius-lg: 12px;
}

body {
  background-color: var(--bg-canvas);
  color: var(--fg);
  font-family: "IBM Plex Sans", system-ui, sans-serif;
}

.mono {
  font-family: "IBM Plex Mono", ui-monospace, Menlo, monospace;
  font-variant-numeric: tabular-nums slashed-zero;
}

.keycap {
  font-family: "IBM Plex Mono", ui-monospace, Menlo, monospace;
  font-size: 11px;
  line-height: 1;
  padding: 3px 5px;
  border-radius: 4px;
  background-color: var(--bg-active);
  border: 1px solid var(--border-strong);
  color: var(--fg-muted);
}

.overlay {
  background-color: var(--bg-raised);
  border: 1px solid var(--border);
  border-radius: var(--radius-lg);
  box-shadow: 0 16px 32px -12px rgba(0, 0, 0, 0.72);
}
```
