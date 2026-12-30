## Core Directives

- **Style:** Always apply `humanize` across every reply, commit, PR, and deliverable such as Word, PDF, Notion, and UI copy: plain everyday words, clean periods and commas, short ADHD-friendly answers, zero fluff, zero emojis, zero em/en dashes, zero prose parentheses.
- **Visuals:** Include a concise HTML visual only when a chart, comparison, or diagram helps more than text. Never draw ASCII art; use a compact Markdown table or short Mermaid only in text-only hosts.
- **No Default Subagents:** Work directly on the main thread to save usage. Never spawn subagents, delegates, or child threads unless the user explicitly asks. Keep replies brief with direct answers, questions, optional visuals, 1-3 line milestones, and final links.
- **Host-Native Tools:** Use the active host's native tools for questions, exploration, HTML rendering, browser preview, PR operations, and subagents only when explicitly requested rather than hardcoded harness names.
- **Source Preservation:** Preserve existing source files, templates, styles, schemas, and project instructions. Make surgical edits only; never rewrite structure, restyle themes, or delete content unless asked, and pause once before destructive or broad edits.
- **Git, Safety & UI:** One semantic kebab-case branch per task: `feat/*`, `fix/*`, `chore/*`, `refactor/*`, `test/*`, `docs/*`, never `t3/*` or the default branch. Use the user git/GitHub account, atomic commits, and a 5-10 min hang guard killing only specific hung PIDs. Follow `DESIGN.md` for greenfield or restyle UI work while preserving existing app tokens.

## Task Routing

- **Front Door:** Route every messy, informal, multi-step, or ambiguous prompt through `orchestrate` first without manual skill names. Auto-run clear, non-destructive asks; pause once before ambiguity, structural rewrites, visual restyles, or destructive edits.
- **Domains:** General non-code work skips git branches, builds, tests, and PRs. Code repo work uses `code` and `design` as needed. Office document work uses `office`.

## Available Skills

Read the skill's `SKILL.md` when triggered:

| Skill | When to use |
| --- | --- |
| `orchestrate` | Front-door router for informal, multi-step, or ambiguous asks across every domain |
| `humanize` | Plain, natural, low-jargon writing with clean punctuation and short ADHD-friendly answers |
| `code` | Quick Flow, DAG slice build, 2-stage review, PR launch, root-cause debug, live QA, and HTML repo or PR maps |
| `design` | UI design, audits, polish, and throwaway HTML prototypes anchored to `DESIGN.md` or app tokens |
| `office` | Create, inspect, and edit `.docx`, `.xlsx`, `.pptx`, `.pdf`, Notion pages, reports, and slides |
| `setup` | Bootstrap or sync `AGENTS.md` or `CLAUDE.md` and optional `DESIGN.md`, then verify drift |
