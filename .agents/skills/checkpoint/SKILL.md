---
name: checkpoint
description: "Capture session state, open decisions, active frontier tickets, and next steps to resume or hand off work cleanly."
---

# Checkpoint

Save intermediate progress and active context so another session or developer can resume without loss of momentum or duplicate effort.

## What to Capture

1. **Current Branch & Git State:** Working branch name, recent commit SHAs, and status of unstaged/staged files.
2. **Goal & Destination:** One-line summary of the feature, refactor, or bug being worked on.
3. **Decisions Made:** Technical choices locked during this session.
4. **Frontier Status:**
   - Completed slices/tickets.
   - Currently active or blocked tickets.
   - Remaining unblocked frontier.
5. **Exact Resumption Step:** The single next command, test, or ticket to tackle upon resuming.

## Format

Output a concise summary in the conversation or write to `.scratch/<feature>/checkpoint.md`:

```markdown
## Checkpoint: [Feature / Task Name]

- **Branch:** `<branch-name>` (`<latest-commit-sha>`)
- **Git Status:** clean / dirty (`<list modified files>`)
- **Completed:**
  - [x] [Slice 1 Title]
- **Current Frontier:**
  - [ ] [Slice 2 Title] (unblocked, ready for `build`)
- **Blockers / Open Questions:** [Any pending dependencies]
- **Resume With:** Run `/build` on ticket [Slice 2 Title].
```
