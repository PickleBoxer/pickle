# Issue tracker

The local task folders, `.agents/tasks/<slug>/` at the repo root, are this repo's issue tracker. Each folder is one issue, and its `todo.md` holds the tasks:

```markdown
# <title>

Status: open
Source: <external issue key and URL; leave the line out when there is none>

- [ ] <task>
  - Acceptance: <a condition you can check>
  - Verify: <command or manual check>
```

Status is `open` (the backlog), `in-progress` or `done`. A `plan.md` beside it holds design decisions. The folders are kept out of git by a `/.agents/tasks/` line in `.git/info/exclude`, so list the directory to find them: search tools skip ignored files.

An external tracker, when one is listed below, sits beside the local folders. Link its issue in `Source:` and keep the task breakdown local. Create, comment on or change an external issue only when the user asks.

## When a skill says "publish to the issue tracker"

Create a task folder with `Status: open`.

## When a skill says "fetch the relevant ticket"

Read the task folder the user names. For an external key or URL, read the issue as its tracker's section below describes.
