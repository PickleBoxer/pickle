# Task files

Work that changes code in several steps has a folder, `.agents/tasks/<slug>/`, at the root of the checkout. The slug is the issue key plus title (`eng-123-order-export`) or a short name. Skip it for quick fixes, questions and research.

`todo.md` says where the work stands. Write it before the first edit:

```markdown
# Export orders as CSV

Source: ENG-123 (https://linear.app/acme/issue/ENG-123)
Branch: ana/eng-123-order-export

## Task 1: Export endpoint

- [x] The file has one row per order
- [ ] Tests pass: `npm test -- order-export`

## Notes

- Decision: stream the file, because large exports ran out of memory
```

- Leave out `Source:` without an issue, and `Branch:` on the main branch.
- Tick a box, here only, once it is done and checked. Do it before you end the turn. The boxes are the only status: none ticked is open, all ticked is done. Work you find later gets a new box.
- Notes start with `Decision:`, `Deviation:`, `Assumption:` or `Not done:`. Correct a note that is no longer true. No progress log.
- `plan.md` is only for work that needs a design: `## Overview`, `## Architecture Decisions`, `## Risks and Mitigations`, `## Open Questions`.
- List `.agents/tasks/` first, because search skips it. Continue the folder of the same work, and never change another one. In a linked worktree, move the folder over from the main checkout, but ask first if only some boxes are ticked.
- Never commit the folders. If git doesn't ignore them, add `.agents/tasks/.gitignore` with `*`.
- Tasks stay local. Write to Linear or another tracker only when the user asks.
