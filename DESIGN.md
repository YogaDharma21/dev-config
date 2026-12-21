# Yoga Design System - Dark Software Spec

> Dark-only, high-precision software design system for tools, creative workstations, spatial consoles, developer IDEs, and production web or mobile apps. Built around domain-native instruments, machined slate-ink tonal layers, steel-blue signal accents, slashed-zero mono telemetry, and zero AI-template repetition.

**Mode:** dark-only. Do not generate light mode, warm-paper sheets, print memos, slide decks, or theme toggles unless explicitly requested by the user.

## Core Philosophy - Break the Template

Every screen must look like a real, flagship, human-engineered piece of software built specifically for its domain, never an AI-generated bento dashboard.

- **Domain-native primary artifact:** at least 50% of the viewport must be the actual working tool for the subject, never generic KPI cards stacked over a bar chart and table.
- **Zero recipe repetition:** never repeat one layout formula such as `top bar -> telemetry strip -> blue hero box + warm stone CTA -> bar chart -> table` across unrelated apps. Only use `--signal-solid` or `--stone` focal blocks when the workflow genuinely calls for one.
- **Full-bleed workspace architecture:** desktop software spans edge-to-edge using split panes, rails, docked inspectors, timelines, canvases, or command bars separated by `1px` structural hairlines rather than floating boxes inside empty margins.
- **Creative signature:** commit to one unmistakable craft detail per app such as a transient-accurate SVG waveform timeline, a non-overlapping vector route map, a causally exact flamegraph with SQL diff gutters, a hardware fader console, or a crisp square-cell pixel matrix rendered in `0.40` to `1.0` `--signal` ink.

## Layout Archetypes by Software Type

Pick a genuinely distinct shell geometry per software category. Never reuse the same `top bar + 240px left rail + center + 320px right inspector` template across sibling products.

| Software Type | Distinct Shell Geometry | Signature Instruments |
|---|---|---|
| Creative / Audio / Video Workstation | Compact top transport header, full-width multitrack timeline canvas, dockable `lg:h-[270px]` **bottom** mixer rack with channel faders and EQ curve. Zero permanent dual sidebars. | Multi-clip SVG regions with silence gaps, outer peak + inner RMS waveforms, triangular fades, clip labels, BPM bar-beat grid, loop bracket, `20` to `32` segment VU meters, log dB faders + Master strip, live SVG EQ curve |
| Spatial / Fleet / Network Ops | **100% edge-to-edge** full-bleed vector map canvas with **floating** compact corner panels and collapsible overlays. Zero permanent fixed sidebars slicing map width. | Curved coastlines with lat/lon ticks, water-only dashed lanes, upright pier gantry cranes, disjoint vessel labels, safe `1280x800` overlay margins, formula-driven tide curve, minute-accurate berth timeline |
| DevTool / IDE / Trace Debugger | Slim `44px` icon activity bar, horizontal split between full-width `h-7` waterfall above and side-by-side code/diff + inspector below, bottom status strip. | Causally nested labeled span bars with ms ruler gridlines, separate old/new diff line columns, `white-space: pre` code gutters, engine-accurate query plans, protocol-exact copy actions |
| Production Workspace / CRM / Finance | `220px` collapsible `hidden lg:flex` left rail, `48px` breadcrumb bar with single `Cmd+K` search, split dense list + detail drawer. | Sortable `10` to `12` row tables with pagination, inline sparkbars, filter chips, keyboard navigation hints, compact urgency markers |
| Mobile Utility / Field App | Compact date/context header, scrollable domain feed, sticky bottom action or `max 5` tab bar with `pb-20` clearance. | Touch-sized `44px` controls, swipeable `7-day` strip, live hardware counter/timer, compact `16px` to `24px` heatmap cells |

## Locked Starter Boilerplate - Copy Verbatim

Prevent token corruption and boilerplate bloat by copying this exact `<head>`, `tailwind.config`, and `<style>` block verbatim. Never add `Material+Symbols+Outlined`, duplicate `<link>` tags, MD3 color keys such as `surface-container-highest` or `error-container`, `borderRadius.full` below `9999px`, `rounded DEFAULT` or `rounded lg` space typos, or 1-item quoted font arrays.

```html
<!DOCTYPE html>
<html lang="en" class="dark">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Product Name - View Context</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;500;600&family=IBM+Plex+Sans:wght@400;500;600&display=swap" rel="stylesheet">
  <script src="https://cdn.tailwindcss.com"></script>
  <script>
    tailwind.config = {
      darkMode: 'class',
      theme: {
        extend: {
          colors: {
            'bg-abyss': '#0b0b0f',
            'bg-canvas': '#101015',
            'bg-rail': '#14141b',
            'bg-panel': '#191922',
            'bg-raised': '#21212c',
            'bg-active': '#2a2a38',
            'border-line': 'rgba(255, 255, 255, 0.09)',
            'border-subtle': 'rgba(255, 255, 255, 0.05)',
            'border-strong': 'rgba(255, 255, 255, 0.16)',
            'fg': '#ecece6',
            'fg-muted': '#9ea1ad',
            'fg-subtle': '#8d92a2',
            'signal': '#93add4',
            'signal-solid': '#506384',
            'signal-fg': '#f4f5f7',
            'signal-soft': 'rgba(147, 173, 212, 0.14)',
            'stone': '#b0afa6',
            'stone-fg': '#101015',
            'ok': '#86bf96',
            'ok-bg': 'rgba(134, 191, 150, 0.13)',
            'warn': '#ddb978',
            'warn-bg': 'rgba(221, 185, 120, 0.13)',
            'err': '#e28d82',
            'err-bg': 'rgba(226, 141, 130, 0.14)',
            'track-1': '#93add4',
            'track-2': '#86bf96',
            'track-3': '#ddb978',
            'track-4': '#c49ba6',
            'track-5': '#9aa4b2',
            'track-6': '#b0afa6'
          },
          fontFamily: {
            sans: ['IBM Plex Sans', 'system-ui', 'sans-serif'],
            mono: ['IBM Plex Mono', 'ui-monospace', 'Menlo', 'monospace']
          },
          borderRadius: {
            'xs': '2px',
            'sm': '4px',
            'DEFAULT': '4px',
            'md': '6px',
            'lg': '8px',
            'xl': '12px',
            'full': '9999px'
          }
        }
      }
    };
  </script>
  <style>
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
      --inset-sheen: inset 0 1px 0 rgba(255, 255, 255, 0.05);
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
      cursor: pointer;
    }
    .range-h::-moz-range-thumb {
      width: 12px;
      height: 12px;
      border-radius: 9999px;
      background: var(--fg);
      border: 1px solid var(--border-strong);
      cursor: pointer;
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
  </style>
</head>
```

Keep `bg-active` strictly `#2a2a38`, distinct from `bg-raised` `#21212c`. Set `style="--pct:${pct}%"` in JS on load and on every `input` event. Never use pitch black `#000000`, deprecated `writing-mode: bt-lr`, or `-webkit-appearance: slider-vertical`.

## Tokens - Dark Tonal Architecture & Contrast

Use muted anodized steel blue `#93add4` / `#506384` as the sole signal accent. Never invent neon cyan `#38bdf8`, electric sky blue, or cool `#0f1418` teal-slate surfaces.

| Level | Token | Value | Role |
|---|---|---|---|
| 0 | `--bg-abyss` | `#0b0b0f` | Recessed canvases, map water, timeline wells, code gutters |
| 1 | `--bg-canvas` | `#101015` | Primary viewport and main pane base |
| 2 | `--bg-rail` | `#14141b` | Docked sidebars, track headers, file trees, transport decks |
| 3 | `--bg-panel` | `#191922` | Inspector groups, docked modules, table containers |
| 4 | `--bg-raised` | `#21212c` | Hover rows, active tabs, selected spans |
| 5 | `--bg-active` | `#2a2a38` | Pressed controls, focused tree rows, active keycaps |

### Borders, Text, Signal, and Hardware LED Colors

| Token | Value | Role |
|---|---|---|
| `--border` | `rgba(255, 255, 255, 0.09)` | Structural `1px` pane splits, bars, and outer panels |
| `--border-subtle` | `rgba(255, 255, 255, 0.05)` | Internal row dividers, ruler ticks, map gridlines, table cells |
| `--border-strong` | `rgba(255, 255, 255, 0.16)` | Active input outlines, focused control frames, keycaps |
| `--fg` | `#ecece6` | Primary crisp text, active labels, headlines |
| `--fg-muted` | `#9ea1ad` | Secondary metadata, inactive nav items, table headers |
| `--fg-subtle` | `#8d92a2` | Lowest-tier readable timestamps, ruler labels; `5.12:1` on `--bg-raised` and `4.57:1` on `--bg-active` |
| `--signal` | `#93add4` | Active playheads, selected route lines, focus rings, active series |
| `--signal-solid` | `#506384` | Solid Steel Blue focal surface paired with `#f4f5f7` text |
| `--signal-soft` | `rgba(147, 173, 212, 0.14)` | Selected row, active nav fill, subtle range band |
| `--stone` | `#b0afa6` | Optional matte Warm Stone accent surface paired with `#101015` ink |
| `--ok` | `#86bf96` | Success states, diff additions, healthy LEDs, headroom |
| `--ok-bg` | `rgba(134, 191, 150, 0.13)` | Borderless positive tint, diff `+` gutter |
| `--warn` | `#ddb978` | Expiring items, latency warnings, caution LEDs, delayed vessels |
| `--warn-bg` | `rgba(221, 185, 120, 0.13)` | Borderless caution tint |
| `--err` | `#e28d82` | Errors, critical spans, diff deletions, overdue alerts, record LED |
| `--err-bg` | `rgba(226, 141, 130, 0.14)` | Borderless error tint, diff `-` gutter |
| `--track-1` | `#93add4` | Steel Blue series or track tint |
| `--track-2` | `#86bf96` | Sage series or track tint |
| `--track-3` | `#ddb978` | Amber series or track tint |
| `--track-4` | `#c49ba6` | Muted Rose series or track tint |
| `--track-5` | `#9aa4b2` | Slate series or track tint |
| `--track-6` | `#b0afa6` | Stone series or track tint |
| `--inset-sheen` | `inset 0 1px 0 rgba(255, 255, 255, 0.05)` | Subtle machined top-edge highlight on tactile buttons and active toggles |

All readable text stays at or above `4.57:1` WCAG AA contrast against its backing surface, with `--fg-subtle` `#8d92a2` verified `5.12:1` on `--bg-raised` and `4.57:1` on `--bg-active`.

Cycle `--track-1` through `--track-6` as reusable series tints, not a 6-row cap. Render `8` to `14` realistic rows, tracks, spans, or vessels so panes fill at least `75%` of their height with zero lower dead voids.

## Typography Scale and Strict Floor

| Role | Family | Weight | Size | Line Height | Letter Spacing |
|---|---|---|---|---|---|
| Meta / Header / Ruler | `IBM Plex Mono` | 500 | 11px | 1.2 | `0.02em` |
| Label | `IBM Plex Sans` | 500 | 12px | 1.3 | `0em` |
| Code / Diff / Table | `IBM Plex Mono` | 400 | 12px | 1.45 | `0em` |
| Body / List Row | `IBM Plex Sans` | 400 | 13px | 1.4 | `0em` |
| Panel Title | `IBM Plex Sans` | 600 | 14px | 1.3 | `-0.015em` |
| Section Heading | `IBM Plex Sans` | 600 | 18px | 1.25 | `-0.02em` |
| Metric Readout | `IBM Plex Mono` | 600 | 22px | 1.15 | `-0.03em` |
| Focal Readout | `IBM Plex Mono` | 600 | `clamp(24px, 5vw, 32px)` | 1.05 | `-0.04em` |

- **Strict `11px` floor:** never emit `text-[9px]`, `text-[10px]`, SVG `font-size="9"`, or SVG `font-size="10"` anywhere, including clip tags, pan markers, Hz ticks, ruler labels, or chips.
- **Mandatory `.mono` class:** apply `.mono` for `tabular-nums slashed-zero` on every clock, ID, callsign, byte count, latency, line number, currency figure, dB readout, port, and ratio. Never put `tabular-nums` inside a `letterSpacing` token string.
- Right-align numeric columns, left-align text columns, add `whitespace-nowrap` on IDs, timestamps, currency, and ratios, and add `min-w-[180px]` on narrative columns.
- Render code, SQL diffs, and JSON with `white-space: pre` inside CSS grid columns for separate old line number, new line number, sign, and escaped code text. Never interpolate raw SQL into `innerHTML` without HTML escaping.
- Keep `+` signs consistent across numeric readouts such as `+0.0 dB` everywhere.

## Data Invariant & Coordinate Contract

Every view must compute its graphics, badges, tables, and inspector payloads from one JS data model and shared math helpers. Never hardcode SVG paths detached from displayed numbers.

### Creative / Audio / Video Workstation

- **BPM bar-beat ruler:** compute gridlines and loop brackets from real `bpm` and time signature beats, never arbitrary `20s` ticks when displaying `124 BPM 4/4`.
- **Per-instrument waveforms:** draw multiple discrete clips with silence gaps, concise clip name headers, an outer peak envelope polygon plus a denser inner RMS core polygon, and triangular fade polygons with non-distorted scaling. Vary envelope shapes across kick transients, hi-hat bursts, sustained pads, and vocal phrases.
- **VU meters & dB math:** render `20` to `32` discrete LED segments filling edge-to-edge proportionally; zero every meter strictly when transport is stopped, silence muted tracks, silence non-soloed tracks while solo is active, and gate active levels by whether the playhead sits inside a clip region. Show true logarithmic dB readouts matching `0 dB / -6 dB / -12 dB / -inf` ticks.
- **Mixer density:** use `flex-1 min-w-[78px]` across channel strips plus a dedicated Master strip so the dock fills `100%` width with zero trailing gap. Use `h-11` or `h-12` compact desktop lanes and `lg:h-[270px]` dock height so all `8` tracks fit cleanly above the fold at `1280x800`. Never wrap protruding fader thumbs or playhead caps in `overflow-hidden`.
- **Live EQ curve:** load realistic musical default band values, not a flat `0 / 0 / 0 dB` line; draw vertical log-frequency gridlines using the exact inverse function of the curve mapping `x = width * Math.log(freq / fMin) / Math.log(fMax / fMin)`. Stack band cards in 2 compact rows when panel width is narrow.

### Spatial / Fleet / Network Console

- **Disjoint coordinate topology:** store coastline polygons, quay aprons, shipping lane waypoints, gantry cranes, vessel positions, and label anchors in one shared map model. Keep land fill distinctly elevated above `--bg-abyss` water using `#1b1b24` with subtle contour strokes and lat/lon edge ticks. Route every dashed geodesic lane strictly through water corridors connecting **every** terminal, never across land polygons. Orient gantry cranes upright perpendicular to quay water faces. Offset vessel callsign labels at least `18px` clear of pier titles, crane icons, and neighbor callsigns.
- **Safe `1280x800` overlay margins:** pad SVG `viewBox` coordinates strictly outside every floating corner overlay bounding box so compass roses, depth soundings, and active vessels are never buried behind overlays.
- **Single-formula tide curve:** generate both the SVG curve points and the live marker `<circle cx cy>` from one cosine formula `tideY(t)` in JS so peak location, labeled water height, and `RISING` or `FALLING` derivative sign always agree.
- **Real berth timeline & slot checks:** compute berth bar `left` and `width` from real start/end minutes against an explicit time axis with a vertical current-UTC cursor line. Before assigning a berth, check open slots: never double-book or silently overwrite an occupied terminal. If all berths are occupied, place the vessel in a queued hold state with ETA and keep its map marker in the anchorage water lane; when assigned to a free berth, move its map coordinates to that quay.
- **Dynamic scroll cue & mobile framing:** compute `Showing X / Y - Scroll` dynamically from actual rendered row heights vs container viewport. On `< 640px`, reframe the SVG `viewBox` in JS around the active harbor sector and provide mobile tabs/drawers for Search, Filters, and Tide telemetry so nothing disappears under `hidden lg:block`.

### DevTool / IDE / Trace Debugger

- **Strict causal timestamps:** validate every span dataset so `child.start >= parent.start`, `child.start + child.duration <= parent.end`, and downstream commits, cache writes, or webhooks start strictly after blocking locks complete.
- **Engine-accurate SQL & cross-pane parity:** match query text, numbers, commas, and decimal precision verbatim across waterfall, left tree, diff, badges, and JSON payload. Separate `CREATE INDEX` schema fixes from locking clauses; start `Seq Scan` at `cost=0.00`; reduce buffer hits after indexing; never recommend `SKIP LOCKED` on checkout or ledger mutations where dropped rows corrupt state.
- **Protocol-exact copy & severity:** map copy buttons strictly per protocol: `Copy SQL` for DB, `Copy CLI` for Redis, `Copy grpcurl` for gRPC, and `Copy cURL` for HTTP only. Reserve `--err` strictly for slow or failed spans, never painting healthy fast queries red. Show concise operation names in left tree rows instead of repeating `pg-eu-west` five times. Suppress inline bar labels when span width is under `72px`.
- **Density & dynamic diff pane:** use `h-7` waterfall rows so all `10` spans fit cleanly at `1280x800`. Bind `Before` and `After` badges dynamically on every span switch, and render full formatted query context plus `EXPLAIN ANALYZE` node or buffer breakdown rows so `#pane-diff` fills at least `70%` of its height with zero dead voids.

## Machined Micro-Craft & Zero-Dead-Chrome JS

- **Bespoke brand mark & domain SVGs:** draw one custom `16x16` inline SVG mark per app and crisp `16x16` `stroke="currentColor"` domain icons. Ban generic `8px blue dot + wordmark` marks and Material Symbol font icons like `dock` mapped onto piers or audio gear.
- **Zero dead chrome:** every visible button, left activity rail icon, desktop nav tab, header icon, filter chip, search input, and `<kbd>` shortcut chip must execute live state mutation across **all** dependent panes. Remove any control you do not wire. Show each primary CTA, KPI, and `Cmd+K` hint exactly once per screen.
- **Targeted DOM updates:** mutate classes, text nodes, styles, and SVG attributes in place rather than tearing down and rebuilding entire mixer or timeline containers on click.
- **Flush nav underlines:** style horizontal nav tabs with `h-full flex items-center border-b-2` sitting flush on the header bottom border, never floated upward with `pb-1`.
- **Accessible hardware controls:** add explicit `aria-label` attributes on icon buttons, faders, pan controls, EQ sliders, and M/S/R toggles. Display `Cmd+K`, `Space`, `M`, `S`, `R`, `J/K`, `Enter` keycaps only when wired in `keydown`.
- **Modal & copy behavior:** close dialogs on `Escape` and backdrop click, focus synchronously after unhiding without `setTimeout`, and execute highlighted matches on `Enter`. Never use `setTimeout` to reset button text labels; persist `Copied` state until the user selects a different item.
- **Subtle pixel-halftone art:** allowed strictly when purposeful, such as a compact brand mark, empty-state glyph, or hardware grille accent built from square `2px`-radius cells at `0.40` to `1.0` opacity in `--signal` or `--fg`.
- **Custom controls only:** replace raw native `<select>` popups, `<input type="number">` spinners, and `<input type="date">` popups with styled `.overlay` popovers and `inputmode="decimal"` fields.

## Copy Silence Test and Grounded Naming

- If a title, icon, metric, or keycap communicates meaning, delete the helper subtitle or description sentence.
- Zero vanity status words or pills such as `Active`, `Loop Active`, `Online`, `Operational`, `Healthy`, `Live`, or `Normal`. Use terse operational labels such as `LOOP ON` / `LOOP OFF`, `M`, `S`, `R`, `412ms`, or `ETA 14:20`.
- Zero em dashes, en dashes, emojis, ASCII `->` arrows, or parentheses in `<title>`, static UI prose, filter counts, badges, AND dynamic JS data strings such as SQL diff notes, labels, or tooltips. Use plain hyphens and bare counts such as `Track 02 - Sub Bass`, `All 10`, `TRACKS 10`, `CENTER`, and `EXPLAIN ANALYZE`.
- **Grounded names only:** ban cliché AI names such as `Kestrel`, `Northstar`, `Vespera`, `Meridian`, `Halcyon`, `Helios`, `Nexus`, `Apex`, `Aether`, `Orion`, `Vanguard`, `Nebula`, `Elena Vance`, `M. Vance`, `S. Patel`, or `A. Chen`. Use realistic names such as `MV Nordic Tern`, `Pier 14`, `D. Kowalski`, `H. Takahashi`, `R. Okafor`, `T. Lindholm`, `pg-eu-west`, `checkout-svc`, or `Analog Rhodes`.

## Shapes, Nesting, and Elevation

- **Concentric radii:** `2px` pixel cells, meter LEDs, span ticks; `4px` cards, panes, keycaps, tracks; `6px` outer modules and drawers; `8px` buttons, inputs, segmented controls; `12px` floating dialogs/popovers only; `9999px` LED dots and circular knobs.
- **One border layer max:** separate docked regions with single `1px` `--border` split lines directly on the canvas. Inside cards, panels, or docks, use borderless `--bg-abyss` / `--bg-panel` / `--*-bg` tonal fills on transport boxes, EQ band cards, mixer readout chips, slider housings, timeline bars, and diff tags. Never nest 4-sided borders inside bordered containers.
- **Elevation:** `box-shadow: none` on every static panel, bar, track, fader thumb, and rail. Floating `.overlay` panels use opaque `rgba(25, 25, 34, 0.96)` and `0 16px 32px -12px rgba(0, 0, 0, 0.72)` with **zero `backdrop-filter: blur()`** glassmorphism.
- **Motion:** `120ms cubic-bezier(0.2, 0, 0, 1)` on color, background, and border transitions; `100ms` `scale(0.98)` only on compact hardware buttons/toggles; zero bouncy springs or `duration-300`.

## Responsive Mechanics - Mobile 390px Architecture

- **Scroll safety:** apply `min-h-screen lg:h-screen lg:overflow-hidden` on `body` only; never set `overflow: hidden` on `html` or unconditional `h-screen overflow-hidden` on `body`.
- **Single-pane mobile tab switchers:** below `1024px`, render a `44px`-tall bottom tab bar showing **one primary pane** at full `390px` width at a time:
  - Workstation: `Timeline`, `Mixer`, `EQ`.
  - Spatial map console: `Map`, `Queue`, `Manifest`.
  - IDE / debugger: `Waterfall`, `Diff`, `Inspector`.
  Place toggled panes as **direct siblings** inside one flex container, OR toggle `hidden` on split-row wrapper containers too so empty `flex-1` wrappers never steal `50%` of the viewport. In JS tab handlers, always swap `hidden` with `flex` explicitly alongside `lg:flex` so revealed panes never collapse to `display: block`.
- **Flexible wrapping toolbars:** use `min-h-9 h-auto py-1.5 flex-wrap` instead of fixed `h-9` on headers and sub-toolbars. Hide secondary BPM badges, loop descriptions, legend chips, and desktop `Cmd+K` hints below `640px` using `hidden sm:flex`. Keep mobile input placeholders concise so text never truncates mid-word. Keep mobile zoom/tab tap targets at least `44px`.
- **Guarded horizontal scroll:** wrap wide timelines, multitrack lanes, waterfalls, and code diffs inside `overflow-x-auto` containers with `min-w-[680px]` inner tracks. Stack or shorten mobile track headers on `< 640px` instead of crushing titles to `Track 01 -...`. Cap mobile waterfall label column width at `w-[136px] sm:w-[240px]` inside the scrollable track. Keep playhead lines and ruler caps inside the same scrollable wrapper.

## Banned Patterns

- Light mode, `#f1f0eb` paper backgrounds, print layouts, fake document headers, or theme toggles unless asked.
- Repeating one `blue KPI card + warm stone CTA + bar chart` template across unrelated software products.
- `Material+Symbols+Outlined`, duplicate `<link>` tags, MD3 token keys, `rounded DEFAULT` / `rounded lg` typos, `borderRadius.full != 9999px`, 1-item escaped font arrays, missing `color-scheme: dark`, `bg-active == bg-raised`, and missing `.mono` `tabular-nums slashed-zero`.
- Rounded floating pill docks, `backdrop-filter: blur()` glassmorphism, neon purple-blue gradients, glossy 3D blobs, or fake device bezels.
- ASCII art, box-drawing wireframes, diagonal hatch fills, striped SVG patterns, or decorative corner wireframe arcs/crosshairs.
- Nested 4-sided borders on transport boxes, EQ band cards, mixer readouts, calendar cells, table rows, or chips inside bordered panels.
- Raw native OS `<select>`, `type="number"` spinners, `type="date"` icons, unfilled range tracks, deprecated `writing-mode: bt-lr`, or `overflow-hidden` clipping fader thumbs/playheads.
- Cliché AI names, `8px blue dot + wordmark` marks, filler subtitles, duplicate CTAs/KPIs/Cmd+K hints, text below `11px`, emojis, em/en dashes, ASCII `->`, parentheses in UI or dynamic JS strings, `ACTIVE`/`Loop Active` vanity labels, and domain-wrong actions like `Copy cURL` on Redis/gRPC/DB spans.
- Sine-sum pillow waveforms without RMS cores/clip headers, dead flat EQ lines with misaligned Hz grids, stopped phantom VU meters, vessels grounded on land, lanes crossing land, detached tide dots, double-booked berths, `child.end > parent.end` trace timestamps, `SKIP LOCKED` ledger cost myths, `href="#"` stubs, dead rail/nav/header icons, `setTimeout` button resets, full subtree re-renders, `pb-1` floated active underlines, unconditional `h-screen overflow-hidden`, empty `flex-1` mobile wrappers, and `hidden` removed without restoring `flex`.
