# Yoga Design System - Editorial and Software Spec

Dark-first design system covering two distinct worlds: calm minimalist showcases and precision software tools.
Blanket bans on visual craft produce sterile grey templates. Restraint, silence, and open canvas are intentional design moves, never empty bugs.

## 1. Classify the Surface First

Pick one mode before choosing layout, surfaces, radii, or chrome. Never leak tool chrome onto a showcase or leave an operations console sparse.

When updating an existing repository, preserve its own canvas tint, accent, font family, radii, and spatial rhythm unless the user explicitly asks for a full visual overhaul.

| Mode | Examples | Density | Variance | Negative Space | Default Chrome |
|---|---|---|---|---|---|
| Showcase and Editorial | Portfolios, product suite landings, case studies, brand sites | 2 / 10 | 8 / 10 | 55% to 80% | Quiet wordmark or 2 to 4 plain links only |
| App and Workspace | SaaS apps, trackers, CRMs, settings, dashboards | 6 / 10 | 6 / 10 | 25% to 40% | Concise top bar or 220px rail only when routes earn it |
| Tool and Instrument | IDEs, debuggers, audio editors, node graphs, spatial maps | 8 / 10 | 7 / 10 | 15% to 30% | Edge-to-edge split panes, >= 50% real working artifact |
| Doc, Deck, and Inline HTML | PDF reports, Notion, slides, inline host renders | 3 / 10 | 7 / 10 | 40% to 70% | Warm paper `#f1f0eb` docs, 16:9 single-idea slides, transparent host frame |

Declare these four dials before building any new view:
- **Density `1-10`:** Low for breathing room and calm reading; high for instruments and dense tables.
- **Variance `1-10`:** Low for focused centered utility; high for bold asymmetry and monumental hierarchy.
- **Motion `1-10`:** Low for instant crisp mechanical state changes; medium for calm staggered reveals or tactile deck physics.
- **Quietness `1-10`:** How aggressively extra labels, counters, buttons, and borders stay stripped away.

## 2. Creative Signature, Silence, and Restraint

Every primary view must commit to **1 or 2** unmistakable moves while keeping everything else quiet. Never retreat into a uniform grid of identical grey bordered cards just to feel safe.

Pick moves that match the chosen mode:
1. **Monumental typography:** Giant tight-tracked display headlines or interactive project lists carrying the viewport on an open canvas.
2. **Intentional negative space:** Leaving 55% to 80% of the viewport as calm uninterrupted canvas around one portrait, product, or interactive deck.
3. **Asymmetric tension:** Uneven column ratios such as `1.4fr 0.75fr` or staggered hero rhythm rather than equal 3-column bento clones.
4. **Tactile preview artifact:** One crisp live preview card, stacked deck, or masked editorial portrait showing the real product without surrounding dashboard chrome.
5. **Solid focal block:** Up to one `--pigment` block and one `--stone` action slab in App or Workspace views, flat with zero extra borders or corner lines.
6. **Clean pixel-halftone or domain instrument:** One square-cell SVG accent at `0.35` to `1.0` opacity on quiet views, or a real waveform, timeline, graph, or trace pane on Tool views.
7. **Slashed-zero ratio anchor or hairline telemetry strip:** Reserved strictly for Apps and Tools that carry real live numbers.

Do not stack more than two signature moves on one screen. Restraint keeps the chosen move sharp.

### Copy Silence Test

If the title, image, button, or metric already communicates it, delete the supporting line. Silence beats explanation.

| Delete this filler | Use this instead |
|---|---|
| `Overview` + `Monitor your metrics and activity in real time` | `Overview` |
| `Add Campaign` + `Create a Campaign.` | `Add Campaign` |
| `1.8h` + `Updated 2m ago` invented timestamp | `1.8 / 6H` |
| `No team members` + `Invite your team to collaborate on this project.` | `No members` + `Invite` button |
| `ACTIVE`, `Online`, `Live`, `Healthy`, `Operational`, `Connected` vanity pills | Omit completely |
| `01 / 04`, `Showing 3 / 3`, `J K switch app` on calm showcases | Omit unless requested |

### Subtle Art Budget

- **Allowed:** One purposeful focal moment per view, such as a refined masked portrait, tactile stacked UI replicas, square-cell pixel-halftone SVG art, or a live working canvas instrument.
- **Banned:** ASCII art, box-drawing wireframes, diagonal hatch patterns, glossy 3D blobs, stock filler photography, corner crosshairs, floating glassmorphism blur, and unprompted neon cyan or electric purple gradients.

## 3. Tokens, Typography, and Shape Language

Never use pitch black `#000000` for page canvases. Match surface tint, primary button ink, and corner radius to the mode instead of forcing one slate-blue console skin onto every project.

### Surface Families

| Family | Use For | Abyss / Canvas | Card / Panel | Raised / Active | Primary CTA |
|---|---|---|---|---|---|
| Charcoal Default | Showcase and Editorial | `#0b0c0e` | `#121418` | `#181a1f` / `#1e2128` | `#f3f3f0` fill with `#0b0c0e` ink |
| Slate-Ink | App, Workspace, and Tool | `#0b0b0f` / `#101015` | `#14141b` rail / `#191922` panel | `#21212c` / `#2a2a38` | `#93add4` fill with `#0b0b0f` ink or `#ecece6` neutral |
| Warm Paper | Docs, PDFs, Notion, explicit light mode | `#f1f0eb` | `#faf9f5` | `#e5e3da` | `#16171d` fill with `#faf9f5` ink |

### Text, Hairlines, and Semantic Tokens

| Role | Dark Charcoal | Dark Slate-Ink | Light Warm Paper | Notes |
|---|---|---|---|---|
| Foreground | `#f3f3f0` | `#ecece6` | `#16171d` | Primary headlines and copy |
| Muted | `#9ca0a8` | `#9ea1ad` | `#555863` | Secondary labels and links |
| Subtle | `#878c98` | `#8d92a2` | `#5f626e` | Lowest readable metadata, `4.5:1+` AA |
| Border | `rgba(255,255,255,0.09)` | `rgba(255,255,255,0.09)` | `rgba(22,23,29,0.12)` | Outer structural hairline only |
| Border Subtle | `rgba(255,255,255,0.05)` | `rgba(255,255,255,0.05)` | `rgba(22,23,29,0.06)` | Inner row dividers |
| Signal Soft | `rgba(147,173,212,0.14)` | `rgba(147,173,212,0.14)` | `rgba(51,74,110,0.11)` | Selection highlight fill |
| OK / Warn / Err | `#86bf96` / `#ddb978` / `#e28d82` | `#86bf96` / `#ddb978` / `#e28d82` | `#2f6b45` / `#855e18` / `#a84136` | Actionable states and diffs only |
| Track Cycle 1-6 | `#93add4` `#86bf96` `#ddb978` `#c49ba6` `#9aa4b2` `#b0afa6` | same | darkened AA equivalents | Data series only |

Optional single-pigment swaps for App and Tool views with verified `5.5:1+` contrast: Steel Blue `#506384` / `#93add4` default, Moss `#466253` / `#8db8a0`, Oxblood `#744248` / `#d4989f`, Ochre `#755d38` / `#d6b888`. Optional Warm Stone action slab `#b0afa6` dark or `#d8d6cc` light with `#111016` ink. Use `#0b0b0f` ink on `#93add4` buttons for `8.58:1` AAA contrast; never put `#264162` on `#93add4`. For readable secondary and metadata text always use `#9ca0a8` / `#878c98` on Charcoal or `#9ea1ad` / `#8d92a2` on Slate-Ink; never emit `#7a7a7c` or MD3 `on-primary-container` on cards or panels.

### Typography

- **Primary UI and Prose:** `IBM Plex Sans`, fallback `system-ui, sans-serif`. Preserve existing project fonts such as `Inter` or `Geist` on repo updates.
- **Data, Code, and Timers:** `IBM Plex Mono`, fallback `ui-monospace, Menlo, monospace`, with `font-variant-numeric: tabular-nums slashed-zero`. Use mono only where content is genuinely technical or numeric; never stamp mono telemetry labels onto calm portfolios.
- **Scale:**
  - Meta and Table Header: `11px` to `12px` `IBM Plex Sans`, `1.3` line height; switch to `IBM Plex Mono` only inside Apps, Tools, and numeric telemetry cells.
  - Labels: `12px` sentence-case.
  - Body: `13px` to `14px` in Apps/Tools, `15px` to `16px` in Showcase/Editorial, `1.45` to `1.6` line height.
  - Titles and Headings: `15px` card, `18px` to `24px` section, tight `-0.02em` tracking.
  - Display Figures in Tools: `22px` to `clamp(28px, 5vw, 44px)` mono.
  - Monumental Showcase Type: `clamp(2.25rem, 6.2vw, 6.25rem)`, weight `400` to `500`, `0.98` to `1.04` line height, `-0.045em` tracking.
- **Readable Type Floor:** `11px` minimum for all outer UI copy, labels, SVG text, chips, and buttons. **Explicit carve-out:** intentionally scaled visual preview thumbnails and mini UI replicas inside a showcase deck may use smaller internal proportions.

### Radii, Borders, and Elevation

- **Showcase and Editorial:** Soft calm corners `12px` to `24px` on cards and feature frames; `9999px` pill allowed for quiet single-row floating navbars or primary CTAs when fitting the brand. Use explicit pixel values such as `rounded-[24px]` and `rounded-[9999px]` when Tailwind aliases shrink `rounded-xl` or `rounded-full`.
- **App, Workspace, and Tool:** Crisp corners `2px` cells, `4px` to `6px` panels/slabs, `8px` controls, `12px` floating overlays.
- **One-border-layer cap:** Never nest bordered boxes inside bordered cards or panes. Separate outer regions with one `1px` hairline and use tonal fills, whitespace, or single horizontal `border-subtle` dividers inside. Inner preview frames inside a bordered showcase card use tonal fill with zero border.
- **Elevation:** Static panels use `box-shadow: none`; floating popovers, dialogs, and optional tactile card stacks may use `0 20px 44px -20px rgba(0, 0, 0, 0.80)`.

## 4. Mode-Specific Layout Rules

### 4A. Showcase and Editorial

- Start from the content, never from an app shell. A portfolio needs a generous editorial portrait frame rather than a tiny avatar, concise intro, links, and calm project cards. A suite landing needs its wordmark, focal titles, product preview, and plain footer links.
- Let open canvas breathe. A `max-w-[1000px]` centered column or wide edge-to-edge editorial grid with 55% to 80% empty space is success, not wasted room.
- **Do NOT inject:** left navigation sidebars, breadcrumb headers, `Cmd+K` search bars, filter chip bars, route counts, pagination counters, keyboard hint badges, fake dashboards, invented widgets, or token-comparison strips unless explicitly requested.
- Keep static previews calm and truthful to the real product; give each adjacent project card a distinct preview layout such as a horizontal timer bar, a full-width ledger list, and a compact balance summary rather than cloning one repeated card template, and never turn portfolio screenshots into noisy interactive mini-apps to satisfy density targets.
- When stacking floating dark preview cards on `#0b0c0e`, give back cards subtle luminance lift plus a `1px` `rgba(255,255,255,0.06)` edge so depth stays visible.
- Prioritize touch and pointer alike: avoid hover-only dead ends on phones. Pair hover reveals with clear tap, swipe, or direct link targets at `44px` minimum height.

### 4B. App and Workspace

- Use a concise `48px` top bar or collapsible `220px` left rail only when real navigation requires it. Hide secondary chrome cleanly on mobile `390px` via a single-row `h-11` header and bottom tab bar max 5 routes.
- Break uniform KPI rows with asymmetric splits or one hairline telemetry strip plus one focused `--pigment` block.
- Tables scroll inside `overflow-x-auto` containers or stack into compact cards below `640px` without clipping trailing currency or ID columns. Keep IDs, dates, ratios, and currency on `whitespace-nowrap`.

### 4C. Tool and Instrument

Apply these shells strictly when the product actually IS a dense software tool, IDE, debugger, console, or spatial map:
- **Bottom-Dock Instrument:** Wide top canvas above split control deck and inspector using `lg:grid-cols-[minmax(0,1fr)_340px]`. Align bottom pane heights tightly to content instead of leaving hollow slabs beside taller inspectors, and draw waveforms as dense peak bars or smooth DPR canvas curves rather than stretched low-point zigzags.
- **Spatial or Node Canvas:** Full-bleed interactive SVG or canvas occupying >= 55% open center with compact corner `.overlay` inspectors; stack vertically as clean scrollable cards below `1024px`.
- **Split Timeline and Diff IDE:** Slim `44px` icon rail beside wide top timeline/waterfall over split diff/log and detail panes. Size rows to avoid bottom clipping at `1280x800`.
- **Dense Workspace Table:** `220px` rail, `48px` breadcrumb bar with one search input, sortable paginated table.
- Lock desktop split shells with `lg:h-screen lg:overflow-hidden` only when internal panes scroll via `min-h-0 flex-1 overflow-y-auto`. Never put raw `overflow: hidden` on `html` or `body`.

### 4D. Inline Host HTML Visuals

Inside host-themed inline renderers such as T3 Code `html_render`, keep `html`, `body`, and the outer wrapper transparent with zero outer frame or banner title. Inherit neutral host `:root` colors and fonts, apply `#93add4` with `#0b0b0f` ink sparingly for focal emphasis, avoid generic 4-cell KPI grids, and wrap wide tables/SVGs in `overflow-x: auto`.

## 5. Quality Floor and Technical QA

These guardrails prevent bugs and slop without dictating creative composition:

- **Color mode and Stitch safety:** Set `color-scheme` to match the mode. Ignore injected MD3 color keys such as `on-primary-container`, overridden radius aliases such as `rounded-xl` or `rounded-full`, and `Material+Symbols+Outlined` icon fonts. Omit decorative arrows on download, link, and action buttons or draw crisp inline `16x16` `stroke="currentColor"` SVGs, and keep `html { font-size: 16px; }`.
- **Contrast and accessibility:** Verify `4.5:1+` contrast on body, labels, and active interactive controls; dimmed unfocused rows in monumental showcase hover lists are exempt so active-to-inactive hierarchy stays bold. Add visible `2px` `:focus-visible` ring, `aria-label` on icon-only controls, `aria-expanded` and `Escape` close on popovers, `aria-current` on active tabs, and `44px` mobile touch targets. Pair `lg:hidden` mobile nav with `lg:flex`/`lg:block` desktop panes so resizing up never strands a hidden pane.
- **No broken native chrome:** On dark Apps and Tools, avoid raw `<select>`, white `<input type="number">` spinners, and unstyled `<input type="date">` icons; use custom `.overlay` listboxes, `inputmode="decimal"`, and token-styled `<input type="range">` tracks.
- **No dead UI or fake framing:** Every visible control, tab, chip, and link must work with real state or real destinations. Zero `href="#"`, zero fake phone or laptop bezels unless requested, zero `setTimeout` label resets, zero `user-select: none` on body or code blocks.
- **Motion:** Default to `120ms cubic-bezier(0.2, 0, 0, 1)` for crisp control feedback and `100ms scale(0.98)` on compact triggers only. Calm entrance choreography is welcome on Showcases when gated behind `prefers-reduced-motion: reduce`.
- **Copy and names:** Zero emojis, em dashes, en dashes, ASCII `->`, Unicode `→`, or parentheses in prose, UI labels, titles, or dynamic JS strings. Use plain separators such as `|` or `to` between titles, locations, and numeric ranges. Ban cliché names: `Kestrel`, `Northstar`, `Vespera`, `Meridian`, `Halcyon`, `Helios`, `Nexus`, `Apex`, `Aether`, `Orion`, `Vanguard`, `Nebula`, `Elena Vance`, `M. Vance`, `S. Patel`, `A. Chen`.
- **Responsive check:** Test desktop `1280px` and mobile `390px` viewports with zero horizontal overflow, zero clipped labels, and real touch usability.

## 6. Dual-Axis Pre-Output Scorecard

Score every design across **both** axes out of 10. Never trade boldness for safety or safety for mess.

| Axis | Points | Pass Check |
|---|---|---|
| Domain Fit and Restraint | 5 | Correct mode chosen; intentional negative space honored; 1 or 2 clear creative signature moves; zero invented sidebars, counters, or widgets on showcases; zero uniform card grids |
| Anti-Slop Craft and QA | 5 | Verified contrast; clear type hierarchy; one-border cap; zero overflow at `1280px` and `390px`; zero banned copy, clichés, blur slop, native glitches, or dead controls |

A screen passes only when **both** axes score `4 / 5` or higher and total `9 / 10` or higher.

## 7. Quick Start Tokens

```css
/* Default Showcase and Editorial - Charcoal */
:root {
  color-scheme: dark;
  --bg: #0b0c0e;
  --card: #121418;
  --surface: #181a1f;
  --active: #1e2128;
  --border: rgba(255, 255, 255, 0.09);
  --border-subtle: rgba(255, 255, 255, 0.05);
  --fg: #f3f3f0;
  --fg-muted: #9ca0a8;
  --fg-subtle: #878c98;
  --cta-bg: #f3f3f0;
  --cta-fg: #0b0c0e;
  --ring: #93add4;
}

/* App, Workspace, and Tool - Slate-Ink */
[data-surface="tool"], .surface-tool {
  color-scheme: dark;
  --bg-abyss: #0b0b0f;
  --bg: #101015;
  --bg-rail: #14141b;
  --card: #191922;
  --surface: #21212c;
  --active: #2a2a38;
  --border: rgba(255, 255, 255, 0.09);
  --border-subtle: rgba(255, 255, 255, 0.05);
  --fg: #ecece6;
  --fg-muted: #9ea1ad;
  --fg-subtle: #8d92a2;
  --pigment: #506384;
  --pigment-fg: #f4f5f7;
  --signal: #93add4;
  --signal-fg: #0b0b0f;
  --signal-soft: rgba(147, 173, 212, 0.14);
  --stone: #b0afa6;
  --stone-fg: #111016;
  --ok: #86bf96;
  --warn: #ddb978;
  --err: #e28d82;
}

/* Docs, PDFs, Notion, and Explicit Light Mode */
[data-theme="light"] {
  color-scheme: light;
  --bg: #f1f0eb;
  --card: #faf9f5;
  --surface: #e5e3da;
  --border: rgba(22, 23, 29, 0.12);
  --border-subtle: rgba(22, 23, 29, 0.06);
  --fg: #16171d;
  --fg-muted: #555863;
  --fg-subtle: #5f626e;
  --cta-bg: #16171d;
  --cta-fg: #faf9f5;
  --pigment: #3b4f70;
  --pigment-fg: #faf9f5;
  --signal: #334a6e;
  --stone: #d8d6cc;
  --stone-fg: #16171d;
}
```
