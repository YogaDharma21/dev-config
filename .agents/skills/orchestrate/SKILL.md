---
name: orchestrate
description: "Front-door router for any messy, informal, multi-step, or ambiguous task. Classifies domain, runs clear asks end-to-end, and pauses once before ambiguity, rewrites, restyles, or destructive edits."
---

# Orchestrate

Single entry router for informal, incomplete, or multi-step requests. Users never need to name skills manually.

## Always-On Humanize Contract

- Apply `humanize` Ops Mode to terminal status, questions, specs, commits, and PR notes: line 1 direct answer, plain words, clean periods and commas, short ADHD-friendly output, zero fluff, zero emojis, zero em or en dashes, zero ASCII diagrams, zero parentheses in prose.
- Apply `humanize` Deliverable Mode when handing long-form prose, reports, slides, `.docx`, `.pdf`, or Notion copy to `office`: varied sentence rhythm, plain wording, zero raw Markdown leaks.
- Keep replies concise: show user questions, optional HTML visuals only when helpful, 1 to 3 line milestones, and final links.

## Intake and Domain Classification

1. **Inspect first:** For repository tasks, inspect files, interfaces, and git state directly. Never ask what the repo already answers. Spawn a discovery subagent only when the user explicitly asks. For general tasks, gather local context or references first and skip repo checks when none apply.
2. **Classify domain:** Pick one domain or an ordered sequence such as `design`, then `code` Build and Review, then `code` QA mode.
   - `general`: research, writing, analysis, or non-repo decisions. Skip git branches, builds, tests, and PRs.
   - `code`: repo changes, bugs, QA, PRs, or architecture maps. Call `code` Map mode first on unfamiliar repos.
   - `design`: UI audits, polish, visual fixes, or throwaway HTML prototypes.
   - `office`: `.docx`, `.xlsx`, `.pptx`, `.pdf`, Notion pages, reports, or slides.
   - `setup`: repo bootstrapping, rule syncing, skill wiring, or global config.
3. **Greenfield demand probe:** For brand-new product or feature ideas, probe real user demand and the narrowest useful slice alongside technical trade-offs.

## Pause-Once Gate vs Auto-Run

- **Auto-run:** Execute clear, unambiguous, non-destructive tasks straight through using top-recommended conventions aligned with the active repo.
- **Pause once:** Stop once before editing when facing any of these triggers:
  - Ambiguity that changes the outcome, target scope, or public contract.
  - Structural rewrites across multiple modules or document sections.
  - Visual restyles or theme changes to existing apps, components, or templates.
  - Destructive edits including file overwrites, deletes, resets, or token swaps.

## Interview and Planning

1. **Host-native questions:** Use the active host's structured question tool such as `ask_question` with `is_multi_select: true`, maximum 5 options, no manual Custom or Other option, and the top option marked recommended. In hosts without a modal such as CLI, present 1 to 3 concise numbered options inline without parentheses.
2. **Focused rounds:** Ask 1 to 3 high-signal questions per turn until ambiguity clears. Do not build during interview rounds.
3. **Lock scope:** When a visual makes scope or layout clearer, render a concise HTML visual via the host HTML renderer, or a compact Markdown table or 3 to 6 node Mermaid flow in text-only hosts. Then state:
   - Destination: 1 to 2 sentences on what done looks like.
   - Decisions Made: key choices, domain terms, and trade-offs.
   - Out of Scope: explicit boundaries for this task.
4. **Quick Flow:** For clear 1 to 2 file single-seam code tasks, skip spec drafting and hand straight to `code` Build mode.
5. **Spec drafting:** Draft and revise specs directly on the main thread. Spawn a subagent via the host-native delegation tool only when the user explicitly asks.
   - Code Mode fields:
     - Problem: 1 to 2 sentences on current state and requirement.
     - Solution and Seams: module boundaries, data flow, and interface contracts.
     - Verification Seam: fast targeted check, noting when high-risk seams need broader coverage.
     - Out of Scope: explicit exclusions.
     - Vertical Slice DAG: each slice lists `Blocked By`, `Delivers`, and `Verification`.
   - General Mode fields:
     - Goal: 1 to 2 sentences on the target outcome.
     - Deliverables or Steps: ordered milestones with concrete outputs.
     - Trade-offs and Assumptions: key choices settled.
     - Out of Scope: explicit exclusions, omitting git branches, code slices, and test commands.
   - Multi-perspective risk check: when touching auth, migrations, concurrency, or shared UI state, inspect architecture, security, and UX edge cases during spec drafting.
6. **Multi-session state:** Create `.agents/state.md` only for multi-slice or multi-session tasks. Record settled destination, decisions, scope boundaries, and sharded slice context so each build slice loads only its active slice instead of the whole plan.
7. **Confirmation:** On pause-once tasks, show the spec summary and optional visual, collect feedback via the host question tool or concise inline prompt, and revise until approved. On auto-run tasks, hand off immediately without pausing.

## Domain Execution Map

Run domain work directly on the main thread by default. Spawn child subagents only when the user explicitly asks. Do not duplicate domain command steps here.

- Software engineering, Quick Flow, slice builds, 2-stage review, PR launch, root-cause debug, live QA, and HTML repo or PR maps: run `code`.
- UI audits, polish, `DESIGN.md` dial tuning, throwaway HTML prototypes, dual-viewport checks, and Netlify previews: run `design`.
- Office documents, spreadsheets, decks, PDFs, images, and Notion deliverables: run `office`.
- Repo setup, rules, and skill installation: run `setup`.
- Prose compression, anti-AI checks, and visual framing: enforce `humanize`.

## Multi-Domain Sequencing

- UI feature on an existing app: run `design` to lock tokens or audit, `code` to build and review, then `code` QA mode on live flows before Launch mode.
- Unsettled state machine or layout: run `design` prototype mode before drafting the `code` DAG.
- Technical report or slide deck from repo data: inspect repo files via `code` read-only steps, then write and verify via `office`.

## Autonomous Execution and Halt Criteria

Keep running unblocked steps and report 1 to 3 line milestones per completed stage. For code tasks, follow `code` build, bounded review, QA when live UI changed, and launch.

Halt and report to the user only on fatal conditions:

1. Review loop hits the 4-iteration cap with unresolved blocker findings.
2. Debug spiral hits 3 consecutive failures on the identical failure seam.
3. A command repeatedly stalls past 5 to 10 min even after killing the specific hung PID and narrowing scope.
4. Remote git push fails due to authentication or network errors.
5. Fatal harness or test environment failure prevents execution.

When blocked, state the exact failing step, evidence, and single decision needed to resume.
