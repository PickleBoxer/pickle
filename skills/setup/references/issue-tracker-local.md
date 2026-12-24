# Issue tracker

The local task folders, `.agents/tasks/<slug>/` at the repo root, are this repo's issue tracker. Each folder is one issue. Its `todo.md` has a title, a `Status:` (`open` for the backlog, `in-progress` or `done`), a `Source:` when there is an external issue, and the tasks. Its `plan.md` holds the design. The `pickle:planning-and-task-breakdown` skill has the templates, in its `task-files.md` reference.

The folders are kept out of git, so list the directory to find them: search tools skip ignored files.

An external tracker, when one is listed below, sits beside the local folders. Link its issue in `Source:` and keep the task breakdown local. Create, comment on or change an external issue only when the user asks.

## When a skill says "publish to the issue tracker"

Create a task folder with `Status: open`.

## When a skill says "fetch the relevant ticket"

Read the task folder the user names. For an external key or URL, read the issue as its tracker's section below describes.
