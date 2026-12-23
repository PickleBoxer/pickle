# Task folder

Every piece of work that changes code has one folder, whatever its size: `.agents/tasks/<slug>/` in the repo's main checkout. The folders are the local issue tracker. They are always there, kept out of git, and an external tracker (Linear, GitHub, GitLab, Jira) only adds a link. The spec is not in here: it stays committed as `SPEC.md` or `SPEC-<change>.md`.

## Find or create

Every worktree uses the main checkout's folder, because files outside git don't reach other worktrees:

```bash
root=$(git worktree list --porcelain | sed -n '1s/^worktree //p')
mkdir -p "$root/.agents/tasks"
git -C "$root" check-ignore -q .agents/tasks/x ||
  printf '\n/.agents/tasks/\n' >> "$(git -C "$root" rev-parse --path-format=absolute --git-path info/exclude)"
ls "$root/.agents/tasks"
```

Outside a git repo, use the project root and skip the exclude. Exclude only `/.agents/tasks/`: the rest of `.agents/` can hold committed files, such as skills. Search tools skip ignored files, so find existing work with `ls`, not a search.

- **Same work:** update its folder in place.
- **Different work:** make a new folder. Never overwrite, rename or delete another folder: it may be mid-build in another session.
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

- [ ] Totals round half up
  - Acceptance: 10.005 exports as 10.01
  - Verify: `npm test -- order-export`
```

- **Status:** `open` (not started, the backlog), `in-progress` or `done`. Set it when work starts and when it ends.
- **Source:** the external issue, when there is one. Leave the line out otherwise.

## External tracker

The task breakdown stays local, so there is one list to check off. Create, comment on or change an external issue only when the user asks, following `docs/agents/issue-tracker.md` when it exists.

## Limits

The folders exist only on this machine: teammates, CI and cloud sessions don't see them, and `git clean -fdx` deletes them. Put decisions that must last in the spec or an ADR. Keep credentials out.
