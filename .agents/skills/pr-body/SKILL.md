---
name: pr-body
description: "Generate concise, high-signal pull request descriptions with call trees, test evidence, blast radius, and risk assessment."
---

# PR Body

Write pull request descriptions for maximum reviewer clarity and minimal noise. Explain what changed and why, without robotic changelogs or unnecessary boilerplate.

## Template

```markdown
## Overview

1-2 sentences describing what the PR accomplishes and why.

## Key Changes

- Group related changes by feature or concept.
- Explain what changed and why, focusing on behavior and architecture.

## Verification

- List exact checks run: automated test suites, linting, type-checks, or manual smoke tests with output.

## Notes

- Optional: mention migrations, trade-offs, or rollback considerations only if critical.
```

## Guidelines

- **Concise:** Keep it direct and matter-of-fact. Strip filler and generic checklist boilerplate.
- **No AI artifacts:** Zero emojis. Zero em dashes (`—`) or en dashes (`–`). Use regular hyphens (`-`), commas, or periods.
- **PowerShell-safe:** Always write the description to `.pr_description.md` (UTF-8) so `launch` can pass it via `--body-file .pr_description.md`.
