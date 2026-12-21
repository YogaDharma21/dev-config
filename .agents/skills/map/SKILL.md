---
name: map
description: "Map codebases, coupling bottlenecks, and PR diffs in a subagent into interactive editorial HTML diagrams."
---

# Map

Turn unfamiliar repositories, tangled architecture seams, or large pull requests into clear visual maps. Heavy file scanning and HTML generation execute in a child subagent so only the concise summary and rendered visual appear in the main thread.

## Execution Model

Dispatch a child subagent using the host's native delegation tool with `humanize` enforced. The subagent scans the repository, builds the structural summary and self-contained HTML diagram, verifies layout via host preview when available, and hands the HTML artifact back for main-thread rendering.

## Scan -> Map -> Teach Pipeline

1. **Scan:** Inspect directory layout, manifests, entrypoints, import/export edges, or `git diff` targets without dumping raw file trees into chat.
2. **Map:** Group files into domain modules, identify public contracts and data flow paths, and flag high-coupling seams or circular dependencies.
3. **Teach:** Build a single-file interactive HTML diagram tailored to the question:
   - **Codebase map:** Domain modules, entrypoints, and clickable dependency path tracing.
   - **PR walkthrough:** Step-by-step visual diff showing changed seams, blast radius, and test coverage.
   - **Architecture diagnosis:** Highlighted bottlenecks, fan-in/fan-out hotspots, and recommended split seams.

## Diagram Styling Rules

- Follow `DESIGN.md` instead of ad-hoc diagram styles: `11px` minimum font size, `4px` to `6px` node and card radius, `8px` control radius, one-border-layer nesting cap with zero bordered chips inside bordered cards, `tabular-nums slashed-zero` on counts and metrics, and `shadow-none` on static surfaces.
- Maximum 1 accent color over neutral surfaces with `1px` hairline borders, clean inline SVG connectors, zero diagonal hatch fills, zero corner wireframe arcs, and zero vanity status pills.
- Standalone HTML maps use `DESIGN.md` palette and `IBM Plex` fonts directly; host-embedded inline renders stay transparent on the outer element using host `:root` color and font variables while applying every rule above.
- Wrap tables or wide SVGs inside `overflow-x: auto` containers so desktop and `390px` mobile viewports render without horizontal clipping.
