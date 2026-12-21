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

Pick the archetype that matches the software's actual job. Do not reuse the same archetype across distinct products.

| Software Type | Primary Layout Structure | Signature Instruments |
|---|---|---|
| Creative / Audio / Video Workstation | Horizontal multitrack timeline, slim left track header rail, right channel inspector, sticky bottom transport deck | SVG waveforms, timecode ruler `00:00` to `03:20`, draggable playhead line, `M`/`S` hardware toggles, segmented VU level meters, BPM/Key readouts |
| Spatial / Fleet / Network Ops | Full-bleed dark vector map or topology canvas, floating hairline filter bar, left entity queue rail, docked right manifest drawer | Coastlines/contours or node graph, dashed geodesic routes, directional markers, berth/slot timelines, live tide/wind spark curve |
| DevTool / IDE / Trace Debugger | Three-pane docked workspace, left service tree, center waterfall trace above syntax-colored diff/code pane, right payload inspector, bottom status bar | Nested span bars with critical-path marker, error span highlights, line-numbered SQL/JSON diff gutters, copy/replay actions, `p99` status bar |
| Production Workspace / CRM / Finance | `220px` collapsible `hidden md:flex` left rail, `48px` breadcrumb top bar with `Cmd+K` search, split list + detail inspector | Sortable dense tables with pagination, inline sparkbars, filter chips, keyboard navigation hints, compact urgency markers |
| Mobile Utility / Field App | Compact date/context header, scrollable domain feed, sticky bottom action or `max 5` tab bar with `pb-20` content clearance | Touch-sized `44px` controls, swipeable `7-day` strip, live hardware counter/timer, compact `16px` to `24px` heatmap cells |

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
| `--fg-subtle` | `#7d8190` | Lowest-tier readable timestamps, ruler labels, placeholders |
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

Multi-track tools, flamegraphs, and spatial maps may use `--track-1` through `--track-6` as quiet muted data identifiers so distinct lanes read instantly without garish rainbow neon.

## Typography and Precision Data

### Single-Name Font Tokens

Always declare each font family as a bare single name, either `IBM Plex Sans` or `IBM Plex Mono`, inside design-token manifests, with separate CSS fallback array items such as `["IBM Plex Sans", "system-ui", "sans-serif"]`. Never pack comma-joined fallback lists inside one quoted string like `"IBM Plex Sans, sans-serif"`, which causes browsers to fall back to serif.

Always set `font-family: "IBM Plex Sans", system-ui, sans-serif;` on `body` and `font-family: "IBM Plex Mono", ui-monospace, Menlo, monospace;` on `.mono` and numeric instruments.

### Scale and Floor

| Role | Family | Weight | Size | Notes |
|---|---|---|---|---|
| Meta / Header / Ruler | `IBM Plex Mono` | 500 | 11px | Floor minimum; never render text below `11px` |
| Label | `IBM Plex Sans` | 500 | 12px | Sentence-case UI field and control labels |
| Code / Diff / Table | `IBM Plex Mono` | 400 / 500 | 12px | `tabular-nums slashed-zero`, `line-height: 1.45` |
| Body / List Row | `IBM Plex Sans` | 400 / 500 | 13px | Tight editorial spacing, `line-height: 1.4` |
| Panel Title | `IBM Plex Sans` | 600 | 14px - 15px | `letter-spacing: -0.015em` |
| Section Heading | `IBM Plex Sans` | 600 | 18px - 20px | `letter-spacing: -0.02em` |
| Metric Readout | `IBM Plex Mono` | 500 / 600 | 20px - 26px | `tabular-nums slashed-zero`, `-0.03em` |
| Focal Readout | `IBM Plex Mono` | 600 | `clamp(24px, 5vw, 40px)` | `tabular-nums slashed-zero`, `whitespace-nowrap` |

### Formatting Rules

- Right-align numeric columns and left-align text columns in every table.
- Apply `whitespace-nowrap` to IDs, callsigns, timestamps, timecodes, currency, percentages, and ratios.
- Give narrative/description columns `min-w-[180px]` so text never crushes into vertical 5-line strips.
- Keep decimals and units strictly consistent within every view: `$4,287.50` never `$4,287.5`, `118.4%` peak matching `%` bars, exact sums across rows and footers.
- Never use em dashes, en dashes, emojis, or parentheses in static UI prose OR dynamic JS data strings. Use plain ASCII hyphens such as `Track 02 - Sub Bass`.

## Machined Micro-Craft

Details that separate real shipped software from AI mockups:

- **Hardware keycaps:** display terse keyboard shortcuts in `11px` mono chips such as `Cmd+K`, `Space`, `M`, `S`, `J/K`, `R` using `--bg-active`, `1px` `--border-strong`, `4px` radius, and `20px` height.
- **Tactile toggles & indicators:** compact `6px` circular LED dots for status using `--ok`, `--warn`, `--err`, or `--signal` paired with terse labels or abbreviations such as `M`, `S`, `412ms`, or `ETA 14:20` instead of verbose status pills.
- **Active edge markers:** mark the selected sidebar route, span, track, or vessel row with a sharp `2px` `--signal` left edge accent bar and `--bg-raised` fill instead of thick rounded blobs.
- **Real data graphics:** draw authentic inline SVG waveforms, multi-bar VU meters, smooth area/spark curves, map contours with dashed geodesic paths, or nested flamegraph span bars directly aligned to real tick rulers. Never leave empty placeholder rectangles labeled "Chart goes here".
- **Subtle pixel-halftone art:** allowed strictly when purposeful, such as a compact brand mark, empty-state glyph, or hardware grille accent built from square `2px`-radius micro-cells at `0.40` to `1.0` opacity in `--signal` or `--fg`.
- **Custom controls only:** set `color-scheme: dark` on `:root` and `html`. Replace raw native `<select>` popups, `<input type="number">` white spinners, raw `<input type="date">` browser popups, and unfilled range tracks with styled `.overlay` popovers, `inputmode="decimal"` fields, and custom `appearance: none` sliders with filled `--signal` progress segments.

## Copy Silence Test and Grounded Naming

- If a title, icon, metric, or keycap communicates meaning, delete the helper subtitle or description sentence.
- Zero vanity status pills such as `Active`, `Online`, `Operational`, `Healthy`, `Live`, or `Normal`. Reserve borderless `--err-bg`, `--warn-bg`, and `--ok-bg` chips strictly for actionable urgency or diff/severity states.
- **Grounded names only - anti-AI cliché ban:** never invent generic AI-template company or people names such as `Kestrel`, `Northstar`, `Vespera`, `Meridian`, `Halcyon`, `Helios`, `Nexus`, `Apex`, `Aether`, `Orion`, `Vanguard`, `Elena Vance`, `M. Vance`, `S. Patel`, or `A. Chen`. Use realistic, domain-authentic names such as `MV Nordic Tern`, `Pier 14`, `D. Kowalski`, `H. Takahashi`, `R. Okafor`, `T. Lindholm`, `pg-eu-west`, `checkout-svc`, or `Analog Rhodes`.

## Shapes, Nesting, Elevation, and Motion

- **Concentric radii:** `2px` pixel cells, meter bars, and span ticks; `4px` cards, panes, keycaps, tracks, and inner controls; `6px` outer modules and drawers; `8px` buttons, inputs, and segmented controls; `12px` floating dialogs/popovers only; `9999px` LED dots and circular knobs/avatars.
- **Pane splitting over nested cards:** separate docked regions with single `1px` `--border` divider lines directly on the canvas as split panes, NOT bordered cards stacked inside bordered panels inside bordered outer wrappers. Max **one border layer** on any visible container.
- **Shadows:** `none` on every static panel, bar, track, and rail. Reserve `0 16px 32px -12px rgba(0, 0, 0, 0.72)` strictly for floating `.overlay` menus, popovers, command palettes, and modals.
- **Mechanical motion:** `120ms cubic-bezier(0.2, 0, 0, 1)` on color, background, and border transitions; `100ms` `scale(0.98)` only on compact hardware buttons/toggles; zero bouncy springs or `duration-300` transitions.

## Responsive Mechanics

- **Desktop first, `390px` safe:** use `min-w-0 flex-1` on every flex main column and `min-h-screen` natural scroll or tightly scoped independent scroll panes so controls never clip off screen.
- **Sidebar collapse:** desktop side rails from `200px` to `240px` must carry `hidden md:flex` so they never crush a `390px` screen. Pair with a compact mobile header and edge-to-edge bottom bar using `max 5` items, `44px` tap targets, and `pb-20 md:pb-6` clearance.
- **Data tables and timelines:** wrap wide horizontal timelines, code diffs, and dense tables cleanly in `overflow-x-auto` or swap 4+ column lists to crisp stacked row cards below `640px`.

## Banned Patterns

- Light mode, warm-paper `#f1f0eb` backgrounds, print layouts, fake document headers, or theme toggle buttons unless explicitly asked.
- Repeating the same `blue KPI card + warm stone CTA + bar chart` template across unrelated software products.
- Rounded floating centered pill docks, glassmorphism blur cards, neon cyan/magenta/purple-blue gradients, glossy 3D blobs, or fake phone/laptop bezels.
- ASCII art, box-drawing wireframes, diagonal hatch fills, striped SVG patterns, or decorative corner wireframe arcs/crosshairs on panels.
- Nested 4-sided borders on calendar cells, table rows, or status chips inside bordered cards.
- Raw native OS `<select>`, `type="number"` spinner boxes, `type="date"` icons, or unfilled range slider tracks.
- Cliché AI names, filler subtitles, empty placeholder boxes, text below `11px`, emojis, em dashes, en dashes, or parentheses in UI prose.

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
  --fg-subtle: #7d8190;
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
