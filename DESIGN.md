# Yoga Design System - Style Reference

> High-density, editorial dark-first design system for web apps, mobile apps, desktop tools, decks, docs, and inline HTML visuals. Slate-ink surfaces, solid steel-blue and warm-stone focal blocks, slashed-zero telemetry figures, crisp pixel-halftone art, and zero filler copy.

**Theme:** dark-first slate-ink with warm paper light mode and swappable single-pigment accent

Yoga Design System pairs disciplined minimalism with one deliberate creative signature per primary view. Static neutral layers use tonal separation, crisp `1px` hairline borders, tighter `4px` to `6px` architectural corners, and `shadow-none`, reserving `0 16px 32px -12px rgba(0, 0, 0, 0.65)` strictly for floating menus, popovers, and dialogs. Instead of stamping identical grey boxes across a screen, up to two focal blocks invert to uninterrupted solid pigment fills such as Steel Blue `#506384` and Warm Stone `#b0afa6`. All contrast pairings are verified at or above 4.72:1 WCAG AA across dark and light modes.

## Surface Adaptation Matrix

Apply the same palette, radii, typography, and Silence Test across every medium while adapting layout and mode to fit the canvas.

| Surface | Default Mode | Layout and Chrome Rules |
|---|---|---|
| Web apps and dashboards | Dark `#111016` | Full-bleed app shell with `220px` grouped left rail or `48px` top bar, breadcrumbs, `Cmd+K` search, asymmetric bento, 8 to 12 row tables with pagination, and contextual activity or inspector panel |
| Public landing pages | Dark `#111016` | Concise 3 to 5 item header only; never expose full internal app nav on landing |
| Mobile apps and PWAs | Dark `#111016` | Edge-to-edge bottom tab bar max 5 items, `44px` tap targets, safe-area inset padding, zero top hamburger drawer |
| Desktop tools and inspectors | Dark `#111016` | Split panes, hairline vertical dividers, mono status strip, keyboard-first popovers |
| Slides, decks, and posters | Light `#f1f0eb` or Dark `#111016` | Borderless `16:9` frame with zero outer card border around inner panels, one focal idea per slide, oversized `slashed-zero` anchor figure, aligned baselines, zero bullet walls |
| Docs, PDF reports, and Notion | Light `#f1f0eb` | Warm paper print-friendly canvas by default, `1px` horizontal table rules, calm margins, zero dark ink waste |
| Inline host HTML visuals | Host `:root` vars | Transparent outer wrapper inheriting host colors and fonts while enforcing `11px` floor, `6px`/`8px` radii, one-border cap, and Silence Test |

## Creative Signature Slot

Every primary view must commit to **at least one** unmistakable creative move while keeping surrounding chrome quiet and scannable. Never ship a uniform grid of identical bordered cards.

Pick 1 to 2 moves per viewport:
1. **Solid pigment focal block:** elevate the single most important metric or primary action to flat uninterrupted `--pigment` or `--stone` surface with zero extra lines or inner borders.
2. **Asymmetric bento tension:** break equal column grids using uneven ratios such as `1.1fr 0.9fr` or `1.4fr 0.75fr` and varied row heights so layouts carry clear visual weight.
3. **Clean pixel-halftone art:** place one crisp radial, swirl, or Bayer square-grid graphic tinted in `--pigment-text` or monochrome ink inside an empty state, hero split, or quiet visual panel.
4. **Slashed-zero ratio anchor:** pair one oversized `IBM Plex Mono` figure with compact slash-ratio notation such as `1.8 / 6H` or `24 / 32` instead of prose descriptions.
5. **High-density telemetry strip:** compress headline metrics into a razor-thin top strip separated by `1px` vertical rules instead of bulky KPI card rows.

Do not stack all five moves on one screen. Restraint keeps the chosen move bold and readable.

## Production-Scale Density

When asked for a real app, workspace, tool, or full report, never output a tiny 4-row prototype widget centered in empty space. Build full production hierarchy using realistic content volume while keeping every line quiet under the Silence Test:

- **Full-bleed workspace shell:** desktop apps fill the viewport with a `220px` collapsible left rail marked `hidden md:flex` so it collapses cleanly below `768px`, paired with `min-w-0 flex-1` on the main column, workspace switcher, profile footer, `48px` breadcrumb top bar, `Cmd+K` search input, filter chips, and primary action button. Use `min-h-screen` natural scroll rather than `h-screen overflow-hidden` so dense tables and pagination footers remain fully reachable. On `< 768px`, swap to a bottom tab bar with `pb-20 md:pb-6` clearance so content never sits behind navigation.
- **Realistic data volume:** render `8` to `12` varied table rows with resource IDs, owners or clients, urgency status only when actionable, ratios, fixed 2-decimal currency, timestamps, sorting cues, and a pagination footer such as `1-10 / 48`.
- **Multi-zone vertical depth:** pair headline telemetry with an asymmetric chart and focal block zone, a dense operational table or master-detail inspector, and a secondary activity feed or breakdown panel.
- **Full mobile app depth:** include a compact `7-day` date strip, focal live control block, `5` to `6` tracked list items, refined square-cell heatmap, scrollable recent log timeline, quick-add trigger, and persistent bottom tab bar.
- **Full document and report depth:** print-ready warm paper memos and board reviews include doc metadata header, headline summary strip, scaled chart, `6` to `10` row financial or segment breakdown table, open-risk register with owners, and sign-off footer.
- **Arithmetic accuracy:** summary ratios such as `2 / 4`, pagination counts, subtotals, tax, and peak chart callouts must match the actual rows displayed on screen.

## Copy Silence Test

Before keeping any word on screen, apply the Silence Test: if the title, button, icon, or metric already communicates it, delete the supporting line. Silence beats explanation.

| Delete this filler | Use this instead |
|---|---|
| `Overview` + `Monitor your metrics and activity in real time` | `Overview` |
| `Add Campaign` + `Create a Campaign.` | `Add Campaign` |
| `Review unfulfilled` + `Orders waiting to ship.` | `Review unfulfilled` |
| `Export CSV` + `CSV for accounting records.` | `Export CSV` |
| `1.8h` + `Updated 2m ago` filler timestamp | `1.8 / 6H` |
| `No team members` + `Invite your team to collaborate on this project.` | `No members` + `Invite` button |
| `Active`, `Online`, `Operational`, `Normal` vanity pills | Omit completely |

- Never invent placeholder timestamps, explanatory subtitles, or card descriptions to fill space.
- Reserve tinted `--*-bg` status badges strictly for urgent actionable states such as `Overdue`, `Failed`, `High`, or `Expiring`, rendered borderless with zero 4-sided chip borders inside bordered cards. Omit words like `Active` from counters; write `4 Items` rather than `4 Active Items`.
- Enforce `humanize` across all UI copy: zero parentheses in prose or labels, zero emojis, zero em or en dashes, zero marketing fluff.

## Subtle Art Budget

Blanket bans on visual craft produce sterile grey templates. Replace decorative clutter with a strict, high-taste art budget:

- **Allowed:** max 1 geometric pixel-halftone or crisp solid-shape SVG accent per primary view, rendered with square micro-cells on a clean grid. Use `--pigment-text` or monochrome `--foreground` with active cell opacity between `0.35` and `1.0` so marks stay crisp rather than fading into `#1b1a22` dark panels. Hide or collapse cleanly on narrow `390px` viewports if it crowds controls.
- **Banned:**
  - ASCII art, box-drawing characters, and text-symbol wireframes.
  - Diagonal hatch lines, striped SVG patterns, or textured noise inside chart bars and cards.
  - Decorative corner wireframe arcs, crosshairs, or random line overlays on solid pigment blocks or cards.
  - Stock photography, glossy 3D blobs, floating glassmorphism, and unprompted purple-blue gradients.

## Tokens - Colors

### Core Surfaces and Neutrals

| Token | Dark Value | Light Value | Role |
|-------|------------|-------------|------|
| `--background` | `#111016` | `#f1f0eb` | Base page canvas |
| `--foreground` | `#edede8` | `#16171d` | Primary readable text and headlines |
| `--card` | `#1b1a22` | `#faf9f5` | Flat card containers and module panels |
| `--card-foreground` | `#edede8` | `#16171d` | Primary text inside cards |
| `--surface` | `#24232d` | `#e5e3da` | Raised panels, hover fills, secondary containers |
| `--surface-foreground` | `#edede8` | `#16171d` | Primary text on raised surfaces |
| `--surface-inset` | `rgba(255, 255, 255, 0.04)` | `rgba(22, 23, 29, 0.04)` | Nested wells, inner rows, search inputs |
| `--popover` | `#24232d` | `#faf9f5` | Floating menus, popovers, dialogs |
| `--popover-foreground` | `#edede8` | `#16171d` | Text inside floating overlays |
| `--primary` | `#edede8` | `#16171d` | High-contrast neutral action fills |
| `--primary-foreground` | `#111016` | `#faf9f5` | Text and icons on primary fills |
| `--secondary` | `#24232d` | `#e5e3da` | Secondary action fills and neutral chips |
| `--secondary-foreground` | `#edede8` | `#16171d` | Text on secondary fills |
| `--muted` | `#24232d` | `#e5e3da` | Muted control surfaces |
| `--muted-foreground` | `#9c9ea9` | `#555863` | Secondary labels and table headers |
| `--subtle-foreground` | `#8c8f9c` | `#5f626e` | Lowest readable neutral text and placeholders |
| `--accent` | `#24232d` | `#e5e3da` | Subtle interactive highlight surface |
| `--accent-foreground` | `#edede8` | `#16171d` | Text on accent highlights |
| `--border` | `rgba(255, 255, 255, 0.10)` | `rgba(22, 23, 29, 0.12)` | Standard `1px` card boundaries and dividers |
| `--border-subtle` | `rgba(255, 255, 255, 0.06)` | `rgba(22, 23, 29, 0.06)` | Nested row hairlines |
| `--input` | `rgba(255, 255, 255, 0.14)` | `rgba(22, 23, 29, 0.16)` | `1px` borders for text inputs and search fields |
| `--ring` | `#93add4` | `#334a6e` | Keyboard focus outline |

### Signature Pigment and Stone Blocks

Use up to **two** solid inverted blocks per viewport: one `--pigment` primary focal block and one `--stone` secondary action block. Both stay flat, solid, and free of corner lines or gradients.

| Token | Dark Value | Light Value | Role |
|-------|------------|-------------|------|
| `--pigment` | `#506384` | `#3b4f70` | Solid Steel Blue focal block fill |
| `--pigment-foreground` | `#f4f5f7` | `#faf9f5` | Text and icons on `--pigment` |
| `--pigment-text` | `#93add4` | `#334a6e` | Active chart bars, focus rings, pixel-halftone art |
| `--stone` | `#b0afa6` | `#d8d6cc` | Solid Warm Stone secondary action block fill |
| `--stone-foreground` | `#111016` | `#16171d` | Ink text and icons on `--stone` |

### Semantic Status Tokens

| Token | Dark Value | Light Value | Role |
|-------|------------|-------------|------|
| `--destructive` | `#e28d82` | `#a84136` | Destructive buttons and error states |
| `--destructive-foreground` | `#111016` | `#faf9f5` | Text on destructive action fills |
| `--emerald` | `#86bf96` | `#2f6b45` | Positive deltas, completed items |
| `--emerald-bg` | `rgba(134, 191, 150, 0.12)` | `rgba(47, 107, 69, 0.11)` | Urgent positive status tint |
| `--crimson` | `#e28d82` | `#a84136` | Negative deltas, errors, overdue alerts |
| `--crimson-bg` | `rgba(226, 141, 130, 0.13)` | `rgba(168, 65, 54, 0.12)` | Urgent error or overdue badge tint |
| `--amber` | `#ddb978` | `#855e18` | Warnings, expiring states |
| `--amber-bg` | `rgba(221, 185, 120, 0.12)` | `rgba(133, 94, 24, 0.12)` | Urgent warning badge tint |
| `--blue` | `#93add4` | `#334a6e` | Informational focus states |
| `--blue-bg` | `rgba(147, 173, 212, 0.13)` | `rgba(51, 74, 110, 0.11)` | Urgent informational badge tint |

### Swappable Single-Pigment Presets

Keep the exact neutral canvas and warm stone anchor for any project. Swap only `--pigment`, `--pigment-text`, and `--ring` to shift brand mood with verified WCAG AA contrast.

| Preset | Dark `--pigment` | Dark `--pigment-text` | Light `--pigment` | Ratio Dark / Light |
|--------|------------------|-----------------------|-------------------|--------------------|
| Steel Blue default | `#506384` | `#93add4` | `#3b4f70` | `5.57:1` / `7.85:1` |
| Moss | `#466253` | `#8db8a0` | `#334c3f` | `6.15:1` / `8.87:1` |
| Oxblood | `#744248` | `#d4989f` | `#5c2f35` | `7.36:1` / `10.42:1` |
| Ochre | `#755d38` | `#d6b888` | `#594526` | `5.70:1` / `8.65:1` |

## Tokens - Typography

### IBM Plex Sans - UI Structure and Prose
- **Fallback:** `Plus Jakarta Sans, system-ui, sans-serif`
- **Weights:** `400` Regular, `500` Medium, `600` Semibold, `700` Bold
- **OpenType features:** `tabular-nums` on any numeric value rendered in sans
- **Role:** Navigation, labels, headings, body copy, and table cells

### IBM Plex Mono - Telemetry, Ratios, Code, and Timers
- **Fallback:** `ui-monospace, SFMono-Regular, Menlo, monospace`
- **Weights:** `400`, `500`, `600`
- **OpenType features:** `tabular-nums slashed-zero`
- **Role:** Hero focal figures, slash-ratio readouts such as `1.8 / 6H`, top ticker strips, code snippets, resource IDs, and live countdown or stopwatch timers

### Type Scale

| Role | Family | Weight | Size | Line Height | Letter Spacing | Token |
|------|--------|--------|------|-------------|----------------|-------|
| Table Header / Meta | `IBM Plex Sans` | 500 | 11px | 1.3 | `0.02em` | `--text-meta` |
| Label | `IBM Plex Sans` | 500 | 12px | 1.3 | Normal, sentence-case | `--text-label` |
| Body / Row | `IBM Plex Sans` | 400 / 500 | 13px - 14px | 1.4 | Normal | `--text-body` |
| Card Title | `IBM Plex Sans` | 500 / 600 | 15px | 1.3 | `-0.015em` | `--text-card-title` |
| Section Header | `IBM Plex Sans` | 600 | 18px - 20px | 1.25 | `-0.02em` | `--text-section` |
| Metric Value | `IBM Plex Mono` | 500 / 600 | 20px - 26px | 1.15 | `-0.03em`, `tabular-nums slashed-zero` | `--text-metric` |
| Primary Display Figure | `IBM Plex Mono` | 500 / 600 | `clamp(28px, 6vw, 44px)` | 1.05 | `-0.04em`, `tabular-nums slashed-zero` | `--text-display` |
| Focus Mode Timer | `IBM Plex Mono` | 600 / 700 | `clamp(48px, 12vw, 88px)` | 1.0 | `tracking-tighter`, `tabular-nums slashed-zero` | `--text-focus` |

Always declare each font family as a bare single name, either `IBM Plex Sans` or `IBM Plex Mono`, in design-token manifests and separate fallbacks as distinct CSS array items such as `["IBM Plex Sans", "system-ui", "sans-serif"]` so Tailwind and browsers never quote a comma-joined family name and fall back to serif. Always set `font-family: "IBM Plex Sans", system-ui, sans-serif;` on `body` and `font-family: "IBM Plex Mono", ui-monospace, monospace;` on `.tabular-mono`.

Minimum font size across the interface is `11px`. Use `12px` sentence-case labels for standard UI fields; short `11px` uppercase tracked markers are allowed strictly for top telemetry tickers and inside solid pigment focal blocks.

### Data and String Formatting

- Apply `whitespace-nowrap` to resource IDs such as `PRJ-041`, ISO dates such as `2026-12-28`, slash ratios such as `24.5 / 32H`, and currency figures.
- Format fractional currency consistently to two decimals such as `$4,287.50` across all tables, lists, and JS formatters; never emit `$4,287.5`. Whole-dollar KPI headlines like `$12,145` are allowed when consistent within that view.
- Enforce `humanize` inside **dynamic JS data arrays and template strings** as well as static HTML: zero em dashes, zero en dashes, zero parentheses in labels, zero emojis. Use ASCII hyphens such as `Deep Work - PRJ-041`.

## Tokens - Spacing and Shapes

**Base unit:** `4px`  
**Density:** High-density editorial

### Spacing Scale

| Name | Value | Token |
|------|-------|-------|
| 1 | 4px | `--spacing-1` |
| 2 | 8px | `--spacing-2` |
| 3 | 12px | `--spacing-3` |
| 4 | 16px | `--spacing-4` |
| 5 | 20px | `--spacing-5` |
| 6 | 24px | `--spacing-6` |
| 8 | 32px | `--spacing-8` |
| 10 | 40px | `--spacing-10` |
| 12 | 48px | `--spacing-12` |
| 16 | 64px | `--spacing-16` |

### Concentric Border Radius

Architectural surfaces stay crisp and tight; controls stay slightly softer.

| Element | Value | Token | Tailwind Class |
|---------|-------|-------|----------------|
| Micro indicators, bar cells, heatmap units, pixel art cells | 2px | `--radius-xs` | `rounded-[2px]` |
| Static cards, pigment blocks, bento panels | 4px - 6px | `--radius-card` | `rounded-[4px]` or `rounded-[6px]` |
| Inner rows, compact chips, inline tags | 6px | `--radius-sm` | `rounded-sm` |
| Buttons, inputs, search fields, nested panels | 8px | `--radius-md` | `rounded-md` |
| Floating dialogs, sheets, modals | 12px | `--radius-lg` | `rounded-lg` |
| Status dots, switch thumbs, circular arrow triggers | 9999px | `9999px` | `rounded-full` |

### Container Nesting Cap

Enforce a **one-border-layer maximum**. Never wrap a bordered card inside a bordered section panel. Inside a bordered card, calendar frame, or table container, separate inner cells and groups with whitespace or single `1px` `border-subtle` divider lines, never 4-sided nested `border-border` boxes on every day cell or row.

### Shadows

| Name | Value | Role |
|------|-------|------|
| Static Surfaces | `none` | Cards, pigment blocks, telemetry strips, navigation bars |
| Floating Overlay | `0 16px 32px -12px rgba(0, 0, 0, 0.65)` | Dropdown menus, popovers, dialogs |

### Layout

- **Page max-width:** `max-w-md` for mobile workflows, `max-w-2xl` for focused forms, `max-w-7xl` for dashboards
- **Page responsive padding:** `px-4 py-4 sm:px-6 sm:py-6 lg:px-10`
- **Bento / section gap:** `8px` to `16px` for tight architectural rhythm, `24px` between distinct page zones
- **Card inner padding:** `16px` to `20px` via `p-4` or `p-5`

## Components

### Main Surface Card
Flat `#1b1a22` dark or `#faf9f5` light surface using `bg-card`, `1px` border `border-border`, `4px` to `6px` radius, and `shadow-none`. Header uses a plain `15px` medium or semibold title and an optional action control only when actionable. Zero subtitle fluff, zero decorative `surface-inset` icon boxes.

### Pigment Focal Block
Solid flat `--pigment` block with `--pigment-foreground` ink, zero border, zero gradient, zero corner lines, and `4px` to `6px` radius. Holds one primary `IBM Plex Mono` `slashed-zero` display figure sized strictly with fluid CSS `text-[clamp(24px,6vw,44px)]` or equivalent inline `clamp` and `whitespace-nowrap` so slash ratios like `34.5 / 40H` never clip or overflow a `390px` card width. Never pair bare `text-4xl` or `text-5xl` with `whitespace-nowrap` inside mobile cards. When matching a taller sibling card, anchor a concise `11px` mono header at top and one compact hairline-separated footer line at bottom instead of leaving empty mid-block voids. Limit to one `--pigment` block per viewport.

### Warm Stone Action Block
Solid flat `--stone` block with `--stone-foreground` ink, zero border, and `4px` to `6px` radius. Pairs a short uppercase 1 to 3 word action label with a circular arrow trigger and optional compact numeric count. Size height tightly to content using `self-start` or compact padding, typically `88px` to `140px`; never stretch into a tall empty slab beside a taller sibling card. Limit to one `--stone` block per viewport.

### Telemetry Strip
Single slim horizontal readout strip using `1px` bottom border or `divide-x divide-border`. Displays 3 to 6 short `LABEL VALUE` pairs in `11px` `IBM Plex Mono` with `flex-wrap gap-x-6 gap-y-2` or a responsive CSS grid with explicit horizontal and vertical gaps so wrapped pairs on `390px` viewports never collide. Zero surrounding card wrapper and zero explanatory subtext.

### Data Charts and Heatmaps
Use clean **solid flat fills** only: muted neutral bars for baseline values and `--pigment-text` or `--foreground` for the active or peak value. Cap vertical bar width at `24px` to `44px` rather than wide full-slot slabs. Use an explicit fixed-height plot container where the peak bar fills `82%` to `92%` of the plot height directly, never hardcoded around `50%`, so charts never leave a hollow ceiling. Include a `1px` `border-subtle` baseline rule, one max or peak reference tick in `11px` mono using the **exact same unit** as the bar values such as `Peak: 118.4%` for percent bars or `Peak: $64,200` for dollar bars, and concise hover or top numeric value labels so charts read immediately as data. For 12-month bar charts on `< 640px`, wrap in `overflow-x-auto` or switch month labels to single letters such as `J F M` so axis ticks never collide. For habit or activity heatmaps, keep square cells compact at `16px` to `26px` with `rounded-[2px]`, subtle `1px` `border-subtle` empty units, and crisp `--pigment-text` intensity steps at `0.35`, `0.65`, and `1.0` instead of giant chunky blocks dominating mobile screens. Never apply diagonal hatch lines, striped patterns, rainbow gradients, or busy gridlines.

### Responsive Tables and Dense Lists
For 4+ column data tables on responsive web apps, render `hidden sm:table` for desktop and a compact `sm:hidden` stacked row list below `640px` showing ID, primary title, ratio, and currency so trailing columns never vanish off a `390px` screen. If horizontal scrolling is mandatory for wide spreadsheets, wrap strictly in `overflow-x-auto` with `min-w-0` parent constraints and a visible edge scroll affordance. Prevent wrapping on IDs, dates, ratios, and money via `whitespace-nowrap`, and give narrative columns such as `Risk Item` or `Description` a `min-w-[180px]` width so prose never wraps into cramped 5-line strips. Keep completed checklist items at readable `--muted-foreground` contrast at or above `4.72:1` rather than faint faded text.

### Navigation Shell
Desktop apps use a fixed `48px` top bar or slim `56px` icon rail or `220px` collapsible left rail with `1px` `border-border` and `shadow-none`. Public landing pages show a concise 3 to 5 item header only. Responsive web apps and mobile `< 640px` views must show an edge-to-edge full-width bottom tab bar using `flex sm:hidden fixed bottom-0` with max 5 routes, `44px` tap targets, and safe-area padding `pb-[env(safe-area-inset-bottom)]` instead of hiding links or using a top-bar hamburger `Menu` drawer. Put extra routes inside a single `More` sheet. Prefer a `11px` mono date stamp such as `MON DEC 21` in quiet mobile headers over unlabeled three-dot icons. Floating centered `rounded-full` pill docks are banned. Render the dark/light theme switcher in one canonical location per screen, never duplicated in both top bar and settings card.

### Primary and Secondary Buttons
Desktop height `36px` via `h-9`, mobile touch height `44px` via `h-11`, `8px` radius `rounded-md`. Primary uses `bg-primary text-primary-foreground px-4`. Secondary uses `border border-border text-foreground hover:bg-secondary px-3` with `1px` border only.

### Search Input and Custom Form Controls
Desktop height `36px` via `h-9`, mobile touch height `44px` via `h-11`, `8px` radius `rounded-md`, background `bg-surface-inset`, `1px` border `border-input`. Borderless `border-0` and `rounded-full` search pills are banned.

Set `color-scheme: light` on `:root` and `color-scheme: dark` on `.dark` so scrollbars and browser chrome match the canvas. Never rely on unstyled native OS popups or spinners:
- **Selects:** replace raw `<select>` menus with custom ARIA `listbox` triggers and floating `.overlay` popovers using `--popover` background, `1px` `--border`, `--surface` hover rows, keyboard arrow navigation, `Escape` close, and `--pigment` selected accents. Avoid bright OS-blue dropdown highlights.
- **Number fields:** use `type="text" inputmode="decimal"` with numeric validation, or hide native WebKit and Firefox spinners via `appearance: none` and `appearance: textfield`. Never render raw white OS spinner boxes on dark inputs.
- **Date and time pickers:** replace raw `<input type="date">` popups and dark-on-dark native icons with a crisp button trigger, `currentColor` SVG icon, and custom `.overlay` calendar grid matching `--pigment` active day styling.
- **Range sliders:** strip default styling with `appearance: none`, style both WebKit and Mozilla tracks and thumbs using design tokens, and fill the active track segment from minimum to thumb position in `--pigment-text` or `--pigment` via CSS gradient progress variable so the value reads clearly.

### Motion
Use crisp mechanical timing: `transition-colors duration-120 ease-[cubic-bezier(0.2,0,0,1)]` on buttons, links, and interactive rows. Allow subtle staggered opacity reveal once on mount for pixel-halftone art cells. Ban bouncy springs and `active:scale-95 transition-all duration-300` on general clickables; allow `active:scale-[0.98] transition-transform duration-100` only on compact square triggers or switches.

## Do's and Don'ts

### Do
- Commit to 1 or 2 Creative Signature Slot moves on every primary view and adapt layout using the Surface Adaptation Matrix for web, mobile, desktop tools, decks, docs, and inline HTML.
- Use `#111016` canvas, `#1b1a22` cards, `#506384` Steel Blue primary block, and `#b0afa6` Warm Stone action block in dark mode, with `#f1f0eb` paper, `#faf9f5` cards, `#3b4f70` blue block, and `#d8d6cc` stone block in light mode.
- Apply the Copy Silence Test to every heading, card row, button, and empty state.
- Use `IBM Plex Mono` with `tabular-nums slashed-zero` for focal numbers, ratios, tickers, code, and timers, plus `whitespace-nowrap` on IDs, dates, ratios, and fixed two-decimal currency.
- Keep static architectural corners tight at `4px` to `6px`, interactive controls at `8px`, and Warm Stone blocks compactly sized to their content.
- Limit pixel-halftone SVG art to 1 crisp moment per primary view with active cell opacity `0.35` to `1.0`.
- Cap bar chart width at `24px` to `44px` with solid flat fills, a `border-subtle` baseline, and compact peak or bar value ticks.
- Keep wrapped telemetry strips spaced with `gap-x-6 gap-y-2` and verify `390px` mobile layouts show zero clipped columns and use a bottom tab bar.

### Don't
- Do not ship uniform grids where every card shares identical dark fill, height, radius, and border.
- Do not add redundant subtext, explanatory empty-state lectures, fake timestamps, or vanity pills like `Active` or `Online`.
- Do not draw ASCII art, box-drawing diagrams, or text-symbol art anywhere in UI.
- Do not add diagonal hatch lines, striped SVG patterns, or textured noise inside chart bars or cards.
- Do not add decorative corner wireframe arcs, crosshairs, or random line overlays on solid pigment blocks or cards.
- Do not nest bordered cards or 4-sided calendar cells more than one layer deep; use `border-subtle` hairlines inside outer containers.
- Do not wrap a `16:9` slide or report layout in a bordered outer card around bordered inner panels; keep the outer canvas borderless.
- Do not pack fallback fonts inside a single quoted family string like `"IBM Plex Sans, sans-serif"`, which triggers browser serif fallback; keep each token family a bare single name.
- Do not break slash ratios like `34.5 / 40H` across lines on `390px`, hide mobile nav links, or render giant `40px+` heatmap squares on phones.
- Do not render top-bar hamburger `Menu` drawers for primary mobile nav, duplicate theme toggles on one screen, or wide chunky bar charts without value ticks.
- Do not stretch Warm Stone blocks into tall blank slabs or emit inconsistent decimal currency like `$4,287.5`.
- Do not render unstyled native OS `<select>` popups, white `<input type="number">` spinner boxes, unfilled range tracks, or raw `<input type="date">` browser icons and popovers. Use custom `.overlay` pickers and `color-scheme` matching the active theme.
- Do not use pitch black `#000000`, drop shadows on static surfaces, glassmorphism blur, or unprompted purple-blue gradients.
- Do not use emojis, em dashes, en dashes, or parentheses in static UI prose or JS-rendered strings.

## Surfaces and Elevation

| Level | Name | Dark Value | Light Value | Purpose |
|-------|------|------------|-------------|---------|
| 0 | Canvas | `#111016` | `#f1f0eb` | Base page viewport |
| 1 | Card | `#1b1a22` | `#faf9f5` | Flat neutral module cards |
| 1b | Pigment Block | `#506384` | `#3b4f70` | Max 1 solid focal highlight block per viewport |
| 1c | Stone Block | `#b0afa6` | `#d8d6cc` | Max 1 solid secondary action block per viewport |
| 2 | Surface | `#24232d` | `#e5e3da` | Raised secondary fills, dark floating overlays, hover states |
| 3 | Surface Inset | `rgba(255, 255, 255, 0.04)` | `rgba(22, 23, 29, 0.04)` | Nested rows, search inputs, subtle wells |

- **Static cards, pigment blocks, and navigation shells:** `shadow-none`
- **Floating overlays only:** `0 16px 32px -12px rgba(0, 0, 0, 0.65)` with `1px` `border-border`
- **Keyboard focus states:** `2px` `--ring` outline with `2px` offset

## Agent Prompt Guide

**Quick Color Reference**
- dark canvas: `#111016`, light canvas: `#f1f0eb`
- dark card: `#1b1a22`, light card: `#faf9f5`
- dark surface / popover: `#24232d`, light surface: `#e5e3da`
- dark text: `#edede8`, light text: `#16171d`
- dark muted text: `#9c9ea9`, light muted text: `#555863`
- dark subtle text: `#8c8f9c`, light subtle text: `#5f626e`
- dark pigment block: `#506384` fg `#f4f5f7`, light pigment block: `#3b4f70` fg `#faf9f5`
- dark pigment text / chart peak: `#93add4`, light pigment text / chart peak: `#334a6e`
- dark stone block: `#b0afa6` fg `#111016`, light stone block: `#d8d6cc` fg `#16171d`
- dark border: `rgba(255, 255, 255, 0.10)`, light border: `rgba(22, 23, 29, 0.12)`

**Example Component Prompts**
1. *Build an asymmetric dashboard bento on `#111016` with a slim top `IBM Plex Mono` telemetry strip separated by vertical hairlines. Place one solid flat `#506384` focal block on the left with zero border and zero decorative corner lines displaying a `36px` `slashed-zero` figure and `/ 6H` ratio, paired with one `#1b1a22` panel on the right containing a single clean square-cell pixel-halftone SVG accent in `#93add4`. Zero subtext fluff.*
2. *Build a solid flat bar chart inside `#1b1a22` `border border-border rounded-[6px] shadow-none`. Render inactive bars in `rgba(255, 255, 255, 0.16)` and the peak bar in solid `#93add4`. Zero diagonal hatch patterns, zero striped fills, zero legend paragraphs.*
3. *Build one secondary action tile in solid Warm Stone `#b0afa6` with `#111016` ink, `rounded-[4px]`, a short uppercase label, a compact circular arrow trigger, and one ratio readout `24 / 32 ROWS`. Zero extra description sentence.*

## Quick Start

### CSS Custom Properties

```css
:root {
  color-scheme: light;
  --background: #f1f0eb;
  --foreground: #16171d;
  --card: #faf9f5;
  --card-foreground: #16171d;
  --surface: #e5e3da;
  --surface-foreground: #16171d;
  --surface-inset: rgba(22, 23, 29, 0.04);
  --popover: #faf9f5;
  --popover-foreground: #16171d;
  --primary: #16171d;
  --primary-foreground: #faf9f5;
  --secondary: #e5e3da;
  --secondary-foreground: #16171d;
  --muted: #e5e3da;
  --muted-foreground: #555863;
  --subtle-foreground: #5f626e;
  --accent: #e5e3da;
  --accent-foreground: #16171d;
  --pigment: #3b4f70;
  --pigment-foreground: #faf9f5;
  --pigment-text: #334a6e;
  --stone: #d8d6cc;
  --stone-foreground: #16171d;
  --destructive: #a84136;
  --destructive-foreground: #faf9f5;
  --border: rgba(22, 23, 29, 0.12);
  --border-subtle: rgba(22, 23, 29, 0.06);
  --input: rgba(22, 23, 29, 0.16);
  --ring: #334a6e;
  --emerald: #2f6b45;
  --emerald-bg: rgba(47, 107, 69, 0.11);
  --crimson: #a84136;
  --crimson-bg: rgba(168, 65, 54, 0.12);
  --amber: #855e18;
  --amber-bg: rgba(133, 94, 24, 0.12);
  --blue: #334a6e;
  --blue-bg: rgba(51, 74, 110, 0.11);
  --radius: 6px;
}

.dark {
  color-scheme: dark;
  --background: #111016;
  --foreground: #edede8;
  --card: #1b1a22;
  --card-foreground: #edede8;
  --surface: #24232d;
  --surface-foreground: #edede8;
  --surface-inset: rgba(255, 255, 255, 0.04);
  --popover: #24232d;
  --popover-foreground: #edede8;
  --primary: #edede8;
  --primary-foreground: #111016;
  --secondary: #24232d;
  --secondary-foreground: #edede8;
  --muted: #24232d;
  --muted-foreground: #9c9ea9;
  --subtle-foreground: #8c8f9c;
  --accent: #24232d;
  --accent-foreground: #edede8;
  --pigment: #506384;
  --pigment-foreground: #f4f5f7;
  --pigment-text: #93add4;
  --stone: #b0afa6;
  --stone-foreground: #111016;
  --destructive: #e28d82;
  --destructive-foreground: #111016;
  --border: rgba(255, 255, 255, 0.10);
  --border-subtle: rgba(255, 255, 255, 0.06);
  --input: rgba(255, 255, 255, 0.14);
  --ring: #93add4;
  --emerald: #86bf96;
  --emerald-bg: rgba(134, 191, 150, 0.12);
  --crimson: #e28d82;
  --crimson-bg: rgba(226, 141, 130, 0.13);
  --amber: #ddb978;
  --amber-bg: rgba(221, 185, 120, 0.12);
  --blue: #93add4;
  --blue-bg: rgba(147, 173, 212, 0.13);
  --radius: 6px;
}
```

### Tailwind v4 Theme Configuration

```css
@theme {
  --font-sans: "IBM Plex Sans", "Plus Jakarta Sans", system-ui, sans-serif;
  --font-mono: "IBM Plex Mono", ui-monospace, SFMono-Regular, Menlo, monospace;

  --color-background: var(--background);
  --color-foreground: var(--foreground);
  --color-card: var(--card);
  --color-card-foreground: var(--card-foreground);
  --color-surface: var(--surface);
  --color-surface-foreground: var(--surface-foreground);
  --color-surface-inset: var(--surface-inset);
  --color-popover: var(--popover);
  --color-popover-foreground: var(--popover-foreground);
  --color-primary: var(--primary);
  --color-primary-foreground: var(--primary-foreground);
  --color-secondary: var(--secondary);
  --color-secondary-foreground: var(--secondary-foreground);
  --color-muted: var(--muted);
  --color-muted-foreground: var(--muted-foreground);
  --color-subtle-foreground: var(--subtle-foreground);
  --color-accent: var(--accent);
  --color-accent-foreground: var(--accent-foreground);
  --color-pigment: var(--pigment);
  --color-pigment-foreground: var(--pigment-foreground);
  --color-pigment-text: var(--pigment-text);
  --color-stone: var(--stone);
  --color-stone-foreground: var(--stone-foreground);
  --color-destructive: var(--destructive);
  --color-destructive-foreground: var(--destructive-foreground);
  --color-border: var(--border);
  --color-border-subtle: var(--border-subtle);
  --color-input: var(--input);
  --color-ring: var(--ring);
  --color-emerald: var(--emerald);
  --color-emerald-bg: var(--emerald-bg);
  --color-crimson: var(--crimson);
  --color-crimson-bg: var(--crimson-bg);
  --color-amber: var(--amber);
  --color-amber-bg: var(--amber-bg);
  --color-blue: var(--blue);
  --color-blue-bg: var(--blue-bg);

  --radius-xs: 2px;
  --radius-card: 6px;
  --radius-sm: 6px;
  --radius-md: 8px;
  --radius-lg: 12px;
}

@layer utilities {
  .surface {
    background-color: var(--card);
    border: 1px solid var(--border);
    border-radius: var(--radius-card);
    box-shadow: none;
  }
  .surface-pigment {
    background-color: var(--pigment);
    color: var(--pigment-foreground);
    border: 0;
    border-radius: var(--radius-card);
    box-shadow: none;
  }
  .surface-stone {
    background-color: var(--stone);
    color: var(--stone-foreground);
    border: 0;
    border-radius: var(--radius-card);
    box-shadow: none;
  }
  .surface-inset {
    background-color: var(--surface-inset);
    border-radius: var(--radius-sm);
  }
  .search-input {
    background-color: var(--surface-inset);
    border: 1px solid var(--input);
    border-radius: var(--radius-md);
  }
  .overlay {
    background-color: var(--popover);
    border: 1px solid var(--border);
    border-radius: var(--radius-lg);
    box-shadow: 0 16px 32px -12px rgba(0, 0, 0, 0.65);
  }
  .tabular-mono {
    font-family: var(--font-mono);
    font-variant-numeric: tabular-nums slashed-zero;
  }
}
```
