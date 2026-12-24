# Task folder

Work that changes code keeps its tasks in one folder, whatever its size: `.agents/tasks/<slug>/` at the repo root. The folders are the local issue tracker. They are always there, kept out of git, and an external tracker (Linear, GitHub, GitLab, Jira) only adds a link. The spec is not in here: it stays committed as `SPEC.md` or `SPEC-<change>.md`.

## Which folder

Keep the folders out of git with a `.agents/tasks/.gitignore` that holds one line, `*`. Create it with the first task folder if it isn't there. It ignores itself too, and the rest of `.agents/` can still hold committed files, such as skills. Search tools skip ignored files, so list the directory to find existing work.

- **Same work:** update its folder in place.
- **Different work:** make a new folder. Never overwrite, rename or delete another folder: it may be mid-build in another session.
- **Planned in the main checkout:** in a linked worktree with no folder for this work, move it over from the main checkout (first path in `git worktree list`). If it is `in-progress`, ask first.
- **Older layout:** when `tasks/` or `.scratch/<slug>/` holds unfinished work, offer to move it into a task folder. Move it only on a yes.

Slug: the tracker key plus title, kebab-case (`eng-123-order-export`), or a short name.

## Files

```
todo.md       always: the tasks
plan.md       when there are several tasks or a design decision to record
research/     findings and spike results, NN-<topic>.md
fixtures/, captures/, scripts/, vendor-docs/   inputs, raw outputs, probes, files from outside
```

Add only what the work needs. A small fix is a `todo.md` with one task:

```markdown
# Fix rounding in the order export

Status: in-progress
Source: ENG-123 (https://linear.app/acme/issue/ENG-123)
Branch: ana/eng-123-order-export

- [ ] Totals round half up
  - Acceptance: 10.005 exports as 10.01
  - Verify: `npm test -- order-export`

## Notes

- Decision: round each line, not the total, to match the invoice
- Assumption: refunds use the same rounding
- Not done: exports made before the fix keep the old totals
```

- **Before you end a turn that changed code, update `todo.md`:** tick finished tasks, add new decisions and assumptions under `## Notes`, and set `Status:`.
- **Status:** `open` (not started, the backlog), `in-progress` or `done`. Set it when work starts and when it ends.
- **Source:** the external issue, when there is one. Leave the line out otherwise.
- **Branch:** the branch this work goes on, also before it exists: the tracker's suggested name when it has one, else a short one from the title. It links the task to its pull request. Leave the line out when the work stays on the main branch. Writing it down does not allow you to create the branch.
- **Notes:** the last section, when there is something a reviewer or the next session must know: a decision made while building, an assumption nobody confirmed, work left out. One line each, starting `Decision:`, `Assumption:` or `Not done:`, without a checkbox. Correct or remove a line when it stops being true. Decisions made while planning go in `plan.md`.

## External tracker

The task breakdown stays local, so there is one list to check off. Create, comment on or change an external issue only when the user asks, following `docs/agents/issue-tracker.md` when it exists.

## Limits

The folders exist only on this machine: teammates, CI and cloud sessions don't see them, and `git clean -fdx` deletes them. Put decisions that must last in the spec or an ADR. Keep credentials out.
