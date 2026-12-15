## Core Directives

- **Style:** Always apply `humanize`: minimal words, zero fluff, zero emojis, zero em/en dashes, zero parentheses in prose, zero outside attributions.
- **Visuals:** Never draw ASCII art or ASCII box diagrams. Lead explanations, plans, comparisons, and UI reviews with interactive inline HTML via the active host's HTML renderer when available; use compact Markdown tables or short Mermaid only in text-only contexts.
- **Host-Native Tools:** Resolve questions, exploration, subagents, HTML rendering, browser preview, and PR operations using the active host's native tools (for example T3 Code, Codex, or CLI fallbacks) rather than hardcoded harness names.
- **Engineering Principles:** Clarify intent before acting, ship minimum code that solves the problem, make surgical edits only, and verify against concrete criteria.
- **Git, Safety & UI:** One semantic kebab-case branch per task (`feat/*`, `fix/*`, `chore/*`, `refactor/*`, `test/*`, `docs/*`, never `t3/*` or default branch); use the user's git/GitHub account; atomic commits; bound slow commands (5-10 min hang guard, kill only specific hung PIDs); follow `DESIGN.md` for UI projects.

## Task Routing

- **General (Non-Code):** Research, writing, analysis, brainstorming, or non-repo decisions. Skip git branches, builds, tests, and PRs. Apply `humanize` directly for clear asks, or run `scout` -> `spec` when ambiguous or multi-step, delivering interactive HTML visuals when helpful.
- **Code (All Repo Work):** Follow `scout` -> `spec` -> `build` -> `review` -> `launch` (or `yolo` for unattended end-to-end execution). Use `prototype` during `scout` when state or layout cannot be settled by discussion.

## Available Skills

Read the skill's `SKILL.md` when triggered:

| Skill | When to use |
| --- | --- |
| `humanize` | Every response, doc, commit, PR note, and subagent prompt |
| `scout` | Start of any code task, or ambiguous/open-ended general tasks |
| `spec` | Turning settled decisions into a technical slice DAG (Code) or structured plan (General) |
| `prototype` | Unsettled state machines or UI layouts needing live HTML comparison |
| `build` | Implementing approved code slices sequentially in isolated subagents |
| `review` | Verifying diff quality, tests, performance, and security with bounded fix loops |
| `launch` | Pushing a verified branch and creating or updating a GitHub PR |
| `yolo` | Autonomous end-to-end Code execution from prompt to PR without questions |
| `setup-yoga-skills` | Bootstrapping or syncing `AGENTS.md` and `DESIGN.md` in a repository |
