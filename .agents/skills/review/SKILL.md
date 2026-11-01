---
name: review
description: "Inspect code changes along three critical axes: code quality, performance issues, and security vulnerabilities before landing."
---

# Review

Inspect branch changes against three pillars before finalizing or merging: code quality, runtime performance, and security.

## The Three Inspection Axes

Inspect changes with ruthless skepticism. Call out unnecessary code, over-engineering, and bad ideas bluntly without softening feedback.

### 1. Code Quality & Simplicity
- Does the code adhere to existing patterns and conventions in the repo?
- Are abstractions minimal and necessary, or is there unrequested scaffolding?
- Are variable and function names self-documenting?
- Do module seams remain clean with no leaky internal state?
- Is dead code, commented-out code, or unused imports left behind?
- Are there AI artifacts: emojis, em dashes (`—`), or en dashes (`–`) in code or comments?
- Call out unnecessary code, premature generalizations, and over-engineering bluntly without softening feedback. If an implementation approach is a bad idea, state the flaw directly.

### 2. Performance
- Are there unbounded loops, quadratic lookups, or inefficient algorithms?
- Are database queries batch-friendly or do they trigger N+1 query waterfalls?
- Are large objects duplicated or repeatedly serialized in memory?
- Are async operations chained sequentially where they could run concurrently?

### 3. Security
- Are all inputs at trust boundaries validated and sanitized?
- Are SQL queries, shell commands, or HTML templates susceptible to injection?
- Are authentication and authorization checks enforced at every exposed seam?
- Are secrets, tokens, or private keys exposed in source code, logs, or errors?
- Are error messages leaking internal stack traces or database structures?

## Process

1. Run `git diff` against the base branch (e.g. `main`).
2. Evaluate every changed hunk across the three axes.
3. Structure review findings:
   - **Severity:** Blocker (must fix), Warning (should fix), or Suggestion (optional cleanup).
   - **Axis:** Quality, Performance, or Security.
   - **Location:** File path and line numbers.
   - **Finding & Fix:** State the issue clearly and provide the exact replacement code.
4. If blockers are found, resolve them and re-verify tests before proceeding to launch.
