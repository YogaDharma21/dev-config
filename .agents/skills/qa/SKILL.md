---
name: qa
description: "Verify live web apps in a subagent via host browser preview or Playwright across user flows, console errors, and mobile layouts."
---

# QA

Verify running web interfaces end-to-end as a real user before shipping. Execution runs inside a child subagent so navigation logs, snapshots, and raw console traces stay out of the main thread.

## Execution Model

Dispatch a child subagent using the host's native delegation tool with `humanize` enforced. Use the host's native browser preview tools such as `preview_*` first; fall back to Playwright or headless browser CLI only when host preview tools are absent or unsupported. Close any tab opened by the subagent before returning.

## Verification Checklist

1. **Critical user flows:** Walk primary journeys end-to-end, clicking real controls, filling forms, and asserting expected URL, DOM, and persisted state changes.
2. **Console and network health:** Capture browser console errors, uncaught exceptions, and failed 4xx or 5xx network requests triggered during the flow.
3. **Desktop and mobile fit:** Inspect both desktop `1280px` and mobile `390px` viewports. Confirm zero horizontal overflow where `document.documentElement.scrollWidth <= window.innerWidth`, readable text contrast, and accessible tap targets.
4. **Regression test lock:** When Playwright or an end-to-end suite exists in the repo, write or update a targeted test covering the verified flow and confirm it passes with fresh output.

## Output Format

Subagent returns a 3-line summary to the main thread: flows passed or failed, P0-P1 blocker count with exact error or selector, and regression test path or status.
