# Yoga Design System - Style Reference

> High-density, utilitarian dark-first interfaces with neutral light mode, tonal surface separation, 1px hairline borders, and tabular figures.

**Theme:** dark-first with neutral light mode

Yoga Design System specifies high-density, utilitarian interfaces across web, desktop, and mobile. Static layers rely on tonal separation and crisp 1px hairlines with `shadow-none`, reserving drop shadows `0 16px 32px -12px rgba(0, 0, 0, 0.65)` strictly for floating overlays such as menus, popovers, and dialogs. Semantic accents use desaturated mineral tones verified at or above 4.55:1 WCAG AA contrast across light and dark modes. Primary UI uses `IBM Plex Sans` for copy, navigation, headings, balances, KPI numbers, and dates with `tabular-nums`, while `IBM Plex Mono` is reserved strictly for code, resource IDs, log timestamps, and live timers.

## Tokens - Colors

| Token | Dark Value | Light Value | Role |
|-------|------------|-------------|------|
| `--background` | `#0b0c0e` | `#f4f3ef` | Base page canvas |
| `--foreground` | `#f3f3f0` | `#141517` | Primary readable text and headlines |
| `--card` | `#121417` | `#fcfcfa` | Flat card containers and module panels |
| `--card-foreground` | `#f3f3f0` | `#141517` | Primary text inside cards |
| `--surface` | `#181b20` | `#eae8e2` | Raised panels, hover fills, secondary containers |
| `--surface-foreground` | `#f3f3f0` | `#141517` | Primary text on raised surfaces |
| `--surface-inset` | `rgba(255, 255, 255, 0.04)` | `rgba(20, 21, 23, 0.04)` | Nested wells, inner row backgrounds, search inputs |
| `--popover` | `#181b20` | `#fcfcfa` | Floating menus, popovers, dialogs |
| `--popover-foreground` | `#f3f3f0` | `#141517` | Text inside floating overlays |
| `--primary` | `#f3f3f0` | `#141517` | High-contrast action fills and active controls |
| `--primary-foreground` | `#0b0c0e` | `#fcfcfa` | Text and icons on primary fills |
| `--secondary` | `#181b20` | `#eae8e2` | Secondary action fills and neutral chips |
| `--secondary-foreground` | `#f3f3f0` | `#141517` | Text on secondary fills |
| `--muted` | `#181b20` | `#eae8e2` | Muted control surfaces |
| `--muted-foreground` | `#9ca0a8` | `#595b61` | Secondary labels, descriptions, table headers |
| `--subtle-foreground` | `#81858e` | `#66686e` | Lowest readable neutral text, placeholders, inactive tabs |
| `--accent` | `#181b20` | `#eae8e2` | Subtle interactive highlight surface |
| `--accent-foreground` | `#f3f3f0` | `#141517` | Text on accent highlights |
| `--destructive` | `#df8a7e` | `#a84136` | Destructive buttons and error states |
| `--destructive-foreground` | `#0b0c0e` | `#fcfcfa` | Text on destructive action fills |
| `--border` | `rgba(255, 255, 255, 0.11)` | `rgba(20, 21, 23, 0.12)` | Standard 1px card boundaries, dividers, button outlines |
| `--border-subtle` | `rgba(255, 255, 255, 0.06)` | `rgba(20, 21, 23, 0.06)` | Nested dividers and subtle row hairlines |
| `--input` | `rgba(255, 255, 255, 0.14)` | `rgba(20, 21, 23, 0.16)` | 1px borders for text inputs and search fields |
| `--ring` | `#8aa8cf` | `#395d87` | Keyboard focus outline |
| `--emerald` | `#86bf96` | `#2f6b45` | Positive deltas, success states, completed items |
| `--emerald-bg` | `rgba(134, 191, 150, 0.12)` | `rgba(47, 107, 69, 0.11)` | Urgent positive status tint |
| `--crimson` | `#df8a7e` | `#a84136` | Negative deltas, errors, overdue alerts |
| `--crimson-bg` | `rgba(223, 138, 126, 0.13)` | `rgba(168, 65, 54, 0.12)` | Urgent error or overdue badge tint |
| `--amber` | `#dbb979` | `#855e18` | Warnings, pending actions, expiring states |
| `--amber-bg` | `rgba(219, 185, 121, 0.12)` | `rgba(133, 94, 24, 0.12)` | Urgent warning badge tint |
| `--blue` | `#8aa8cf` | `#395d87` | Informational focus states and active indicators |
| `--blue-bg` | `rgba(138, 168, 207, 0.12)` | `rgba(57, 93, 135, 0.11)` | Urgent informational badge tint |

## Tokens - Typography

### IBM Plex Sans - Primary UI Sans
Primary typeface for UI copy, navigation, headings, currency balances, KPI numbers, and dates.
- **Fallback:** `Plus Jakarta Sans, system-ui, sans-serif`
- **Weights:** `400` Regular, `500` Medium, `600` Semibold, `700` Bold
- **Sizes:** `11px`, `12px`, `13px`, `14px`, `15px`, `18px`, `20px`, `24px`, `28px`, `36px`
- **OpenType features:** `tabular-nums` applied to all numeric values in sans
- **Role:** Navigation, body text, labels, headings, balances, KPI metrics, and dates

### IBM Plex Mono - Code and Live Timers
Monospace typeface reserved strictly for technical identifiers and live ticking clocks.
- **Fallback:** `ui-monospace, SFMono-Regular, Menlo, monospace`
- **Weights:** `400`, `500`, `600`
- **OpenType features:** `tabular-nums`
- **Role:** Code snippets, resource IDs, log timestamps, and live countdown or stopwatch timers

### Type Scale

| Role | Family | Weight | Size | Line Height | Letter Spacing | Token |
|------|--------|--------|------|-------------|----------------|-------|
| Table Header / Meta | Sans | 400 / 500 | 11px | 1.3 | Normal | `--text-meta` |
| Label | Sans | 500 | 12px | 1.3 | Normal, sentence-case | `--text-label` |
| Body / Row | Sans | 400 / 500 | 13px - 14px | 1.4 | Normal | `--text-body` |
| Card Title | Sans | 500 / 600 | 15px | 1.3 | `-0.015em` | `--text-card-title` |
| Section Header | Sans | 600 | 18px - 20px | 1.25 | `-0.02em` | `--text-section` |
| Metric Value | Sans | 500 / 600 | 20px - 24px | 1.2 | `-0.025em`, `tabular-nums` | `--text-metric` |
| Primary Display Figure | Sans | 600 | 28px - 36px | 1.15 | `-0.03em`, `tabular-nums` | `--text-display` |
| Focus Mode Timer | Mono / Sans | 600 / 700 | 56px - 96px | 1.0 | `tracking-tighter`, `tabular-nums` | `--text-focus` |

Minimum font size across the interface is `11px`. Use `12px` sentence-case labels instead of `10px uppercase tracking-[0.16em]` micro-caps. Anchor `28px` to `36px` primary display figures top-left in document flow; reserve `56px` to `96px` centered figures strictly for dedicated full-screen focus mode.

## Tokens - Spacing and Shapes

**Base unit:** `4px`  
**Density:** High-density utilitarian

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

Nested radii follow `outer = inner + padding` to keep corners aligned.

| Element | Value | Token | Tailwind Class |
|---------|-------|-------|----------------|
| Micro indicators, bar cells, heatmap units | 2px | `--radius-xs` | `rounded-xs` |
| Inner rows, compact chips, inline tags | 6px | `--radius-sm` | `rounded-sm` |
| Buttons, inputs, search fields, nested panels | 8px | `--radius-md` | `rounded-md` |
| Static cards, dialogs | 12px | `--radius-lg` | `rounded-lg` |
| Floating sheets, modals | 16px | `--radius-xl` | `rounded-xl` |
| Status dots, switch thumbs, circular icon toggles | 9999px | `9999px` | `rounded-full` |

### Shadows

| Name | Value | Role |
|------|-------|------|
| Static Surfaces | `none` | Cards, panels, summary strips, navigation bars |
| Floating Overlay | `0 16px 32px -12px rgba(0, 0, 0, 0.65)` | Dropdown menus, popovers, dialogs |

### Layout

- **Page max-width:** `max-w-md` for mobile workflows, `max-w-2xl` for focused forms, `max-w-7xl` for dashboards
- **Page responsive padding:** `px-4 py-4 sm:px-6 sm:py-6 lg:px-10`
- **Section gap:** `16px` to `32px`
- **Card inner padding:** `16px` to `20px` via `p-4` or `p-5`
- **Element gap:** `8px` to `16px`

## Components

### Main Surface Card
Flat `#121417` dark or `#fcfcfa` light card surface using `bg-card`, `1px` border `border-border`, `12px` radius `rounded-lg`, and `shadow-none`. Header uses a plain `15px` medium or semibold title with an optional right-aligned action or timestamp. Decorative `surface-inset` icon boxes on card headers and KPI cards are banned.

### Summary Strip and Weighted Grids
Prefer unified bordered summary strips with `divide-x divide-border` or asymmetric `2:1` layout splits instead of uniform 3-column or 4-column identical KPI card rows. Each cell contains a `12px` sentence-case label in `muted-foreground`, a `20px` to `24px` metric value in `IBM Plex Sans` with `tabular-nums`, and optional `11px` meta text below.

### Navigation Shell
Desktop uses a fixed `48px` top bar or a `220px` collapsible left rail with `1px` `border-border` and `shadow-none`. Mobile uses an edge-to-edge full-width bottom tab bar with safe-area padding `pb-[env(safe-area-inset-bottom)]`. Floating centered `rounded-full` pill docks are banned.

### Primary Display and Focus Mode
Primary display numbers use `28px` to `36px` `IBM Plex Sans` weight `600` with `tabular-nums` anchored top-left in document flow. Centered `56px` to `96px` figures are reserved strictly for dedicated full-screen focus mode, using `IBM Plex Mono` for live countdown or stopwatch timers.

### Semantic Status
Routine tags and categories use plain text or a `6px` colored dot paired with a text label. Tinted `--*-bg` badges are reserved strictly for urgent actionable states such as `Overdue`, `Failed`, or `Trial ending`:
- Emerald positive urgency: `bg-emerald-bg text-emerald`
- Amber warning urgency: `bg-amber-bg text-amber`
- Crimson critical urgency: `bg-crimson-bg text-crimson`
- Blue informational urgency: `bg-blue-bg text-blue`

### Primary Action Button
Desktop height `36px` via `h-9`, mobile touch height `44px` via `h-11`, horizontal padding `16px` via `px-4`, `8px` border radius `rounded-md`. High-contrast fill `bg-primary text-primary-foreground`, medium weight, with `transition-colors duration-150 cursor-pointer`.

### Secondary and Outline Button
Desktop height `36px` via `h-9`, mobile touch height `44px` via `h-11`, horizontal padding `12px` via `px-3`, `8px` border radius `rounded-md`. Transparent background with `1px` border `border border-border text-foreground hover:bg-secondary`, with `transition-colors duration-150 cursor-pointer`. Do not use `border-2` on hairline buttons.

### Search Input
Desktop height `36px` via `h-9`, mobile touch height `44px` via `h-11`, `8px` border radius `rounded-md`, background `bg-surface-inset`, `1px` border `border border-input`. Contains a `16px` search icon in `muted-foreground` and a transparent text input. Borderless `border-0` and `rounded-full` search pills are banned.

### Motion
Use `transition-colors duration-150` on buttons, links, and interactive rows. Ban `active:scale-95 transition-all duration-300` on general clickables; allow `active:scale-[0.98] transition-transform duration-100` only on compact square triggers or switches.

## Do's and Don'ts

### Do
- Use `#0b0c0e` canvas, `#121417` flat cards, and `#181b20` raised surfaces in dark mode, with `#f4f3ef` canvas and `#fcfcfa` cards in light mode.
- Separate static containers with tonal contrast, `1px` hairline borders, and `shadow-none`.
- Reserve `0 16px 32px -12px rgba(0, 0, 0, 0.65)` drop shadows strictly for floating menus, popovers, and dialogs.
- Use `IBM Plex Sans` with `tabular-nums` for balances, KPI metrics, and dates, and `IBM Plex Mono` strictly for code, resource IDs, log timestamps, and live timers.
- Keep `11px` minimum for table headers and meta text, and `12px` sentence-case for labels.
- Use unified `divide-x` summary strips or asymmetric `2:1` grids instead of uniform 3-column or 4-column KPI card rows.
- Use `h-9` desktop and `h-11` mobile heights with `8px` radius and `1px` borders on outline buttons and search inputs.

### Don't
- Do not use pitch black `#000000`, gradient fills, glassmorphism blur, or drop shadows on static cards.
- Do not use `10px uppercase tracking-[0.16em]` micro-caps labels.
- Do not place decorative `surface-inset` icon boxes inside card headers or KPI cards.
- Do not use floating centered `rounded-full` pill navigation docks or `rounded-full` search inputs.
- Do not use `border-2` on hairline outline buttons or `border-0` on search inputs.
- Do not apply `active:scale-95 transition-all duration-300` to general clickables.
- Do not show vanity status badges like `Online`, `Active`, `Operational`, or `Normal`. Reserve `--*-bg` tints strictly for urgent actionable states.
- Do not add subtitle fluff, emojis, em dashes, or parentheses in UI prose.

## Surfaces and Elevation

| Level | Name | Dark Value | Light Value | Purpose |
|-------|------|------------|-------------|---------|
| 0 | Canvas | `#0b0c0e` | `#f4f3ef` | Base page viewport |
| 1 | Card | `#121417` | `#fcfcfa` | Flat module cards, summary strips, panels |
| 2 | Surface | `#181b20` | `#eae8e2` | Raised secondary fills, dark floating overlays, hover states |
| 3 | Surface Inset | `rgba(255, 255, 255, 0.04)` | `rgba(20, 21, 23, 0.04)` | Nested rows, search inputs, subtle wells |

- **Static cards and navigation shells:** `shadow-none` with `1px` `border-border`
- **Floating overlays only:** `0 16px 32px -12px rgba(0, 0, 0, 0.65)` with `1px` `border-border`
- **Keyboard focus states:** `2px` `--ring` outline with `2px` offset

## Imagery and Layout

Interfaces prioritize live product data over decorative imagery. Avoid 3D renders, stock photography, and decorative illustrations. Icons use `1.5px` or `2px` monochromatic strokes in `currentColor`. Data charts use hairline strokes, flat fills, and `IBM Plex Sans` `tabular-nums` tooltips.

Use centered max-width containers `max-w-md`, `max-w-2xl`, or `max-w-7xl mx-auto` with `px-4 py-4 sm:px-6 sm:py-6 lg:px-10`. Anchor primary display figures top-left in flow, and organize dashboards with unified `divide-x` summary strips and asymmetric `2:1` splits rather than uniform card grids.

## Agent Prompt Guide

**Quick Color Reference**
- dark canvas: `#0b0c0e`, light canvas: `#f4f3ef`
- dark card: `#121417`, light card: `#fcfcfa`
- dark surface / popover: `#181b20`, light surface: `#eae8e2`
- dark text: `#f3f3f0`, light text: `#141517`
- dark muted text: `#9ca0a8`, light muted text: `#595b61`
- dark subtle text: `#81858e`, light subtle text: `#66686e`
- dark border: `rgba(255, 255, 255, 0.11)`, light border: `rgba(20, 21, 23, 0.12)`
- dark accents: emerald `#86bf96`, crimson `#df8a7e`, amber `#dbb979`, blue `#8aa8cf`
- light accents: emerald `#2f6b45`, crimson `#a84136`, amber `#855e18`, blue `#395d87`

**Example Component Prompts**
1. *Build a flat dashboard panel on `#0b0c0e` using `bg-card` `#121417`, `1px` `border-border`, `rounded-[12px]`, and `shadow-none`. Header has a plain `15px` `font-medium` title on the left and a `12px` timestamp or `h-9` `rounded-[8px]` action button on the right. No `surface-inset` header icon box, no subtitle fluff.*
2. *Build a unified summary strip as one `bg-card` `border border-border rounded-[12px] shadow-none` container with `grid grid-cols-1 sm:grid-cols-3 divide-y sm:divide-y-0 sm:divide-x divide-border`. Each cell uses a `12px` sentence-case `muted-foreground` label, a `22px` `IBM Plex Sans` `tabular-nums` value, and `11px` meta text below, paired with an asymmetric `2:1` content grid underneath.*
3. *Build a shell with a fixed `48px` top bar or `220px` collapsible left rail on desktop and an edge-to-edge full-width bottom tab bar with `pb-[env(safe-area-inset-bottom)]` on mobile, using `1px` `border-border` and `shadow-none`. Use `h-9` desktop and `h-11` mobile `rounded-[8px]` controls with `1px` borders on `.search-input` and outline buttons, and `transition-colors duration-150` on interactive elements.*

**Spacing and Type Rules for All Prompts**
- Base unit: `4px`. Page padding: `px-4 py-4 sm:px-6 sm:py-6 lg:px-10`. Card padding: `16px` to `20px`.
- Fonts: `IBM Plex Sans` with `tabular-nums` for UI copy, balances, KPI numbers, and dates; `IBM Plex Mono` strictly for code, resource IDs, log timestamps, and live timers.
- Scale: `11px` minimum for table headers and meta text, `12px` sentence-case labels, `15px` card titles, `28px` to `36px` top-left display numbers.
- Concentric radii: `16px` floating sheets, `12px` static cards and dialogs, `8px` buttons and inputs, `6px` inner rows and chips, `2px` micro indicators, `9999px` only for status dots, switch thumbs, and circular icon toggles.

## Quick Start

### CSS Custom Properties

```css
:root {
  --background: #f4f3ef;
  --foreground: #141517;
  --card: #fcfcfa;
  --card-foreground: #141517;
  --surface: #eae8e2;
  --surface-foreground: #141517;
  --surface-inset: rgba(20, 21, 23, 0.04);
  --popover: #fcfcfa;
  --popover-foreground: #141517;
  --primary: #141517;
  --primary-foreground: #fcfcfa;
  --secondary: #eae8e2;
  --secondary-foreground: #141517;
  --muted: #eae8e2;
  --muted-foreground: #595b61;
  --subtle-foreground: #66686e;
  --accent: #eae8e2;
  --accent-foreground: #141517;
  --destructive: #a84136;
  --destructive-foreground: #fcfcfa;
  --border: rgba(20, 21, 23, 0.12);
  --border-subtle: rgba(20, 21, 23, 0.06);
  --input: rgba(20, 21, 23, 0.16);
  --ring: #395d87;
  --emerald: #2f6b45;
  --emerald-bg: rgba(47, 107, 69, 0.11);
  --crimson: #a84136;
  --crimson-bg: rgba(168, 65, 54, 0.12);
  --amber: #855e18;
  --amber-bg: rgba(133, 94, 24, 0.12);
  --blue: #395d87;
  --blue-bg: rgba(57, 93, 135, 0.11);
  --radius: 10px;
}

.dark {
  --background: #0b0c0e;
  --foreground: #f3f3f0;
  --card: #121417;
  --card-foreground: #f3f3f0;
  --surface: #181b20;
  --surface-foreground: #f3f3f0;
  --surface-inset: rgba(255, 255, 255, 0.04);
  --popover: #181b20;
  --popover-foreground: #f3f3f0;
  --primary: #f3f3f0;
  --primary-foreground: #0b0c0e;
  --secondary: #181b20;
  --secondary-foreground: #f3f3f0;
  --muted: #181b20;
  --muted-foreground: #9ca0a8;
  --subtle-foreground: #81858e;
  --accent: #181b20;
  --accent-foreground: #f3f3f0;
  --destructive: #df8a7e;
  --destructive-foreground: #0b0c0e;
  --border: rgba(255, 255, 255, 0.11);
  --border-subtle: rgba(255, 255, 255, 0.06);
  --input: rgba(255, 255, 255, 0.14);
  --ring: #8aa8cf;
  --emerald: #86bf96;
  --emerald-bg: rgba(134, 191, 150, 0.12);
  --crimson: #df8a7e;
  --crimson-bg: rgba(223, 138, 126, 0.13);
  --amber: #dbb979;
  --amber-bg: rgba(219, 185, 121, 0.12);
  --blue: #8aa8cf;
  --blue-bg: rgba(138, 168, 207, 0.12);
  --radius: 10px;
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
  --radius-sm: 6px;
  --radius-md: 8px;
  --radius-lg: 12px;
  --radius-xl: 16px;
}

@layer utilities {
  .surface {
    background-color: var(--card);
    border: 1px solid var(--border);
    border-radius: var(--radius-lg);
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
}
```
