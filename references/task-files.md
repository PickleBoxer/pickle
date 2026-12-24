# Task files

The plan and tasks of one piece of work live in one folder, `.agents/tasks/<slug>/` at the root of the checkout. The skill or instructions that sent you here say which work needs one.

```
todo.md    always: the tasks and their status
plan.md    for planned work: design decisions, risks and open questions
```

Add `research/`, `fixtures/` or `scripts/` only when the work needs them. The spec is not in here: it stays committed as `SPEC.md` or `SPEC-<change>.md`.

## Which folder

List `.agents/tasks/` first, because search tools skip ignored files.

- **Same work:** update its files in place.
- **Different work:** if another folder is `in-progress` with unchecked tasks, ask whether to finish that first or make a new folder. When nobody can answer, make a new folder and note it. Never overwrite, rename or delete another folder: it may be mid-build in another session.
- **Linked worktree without a folder for this work:** move it over from the main checkout (first path in `git worktree list`). If it is `in-progress`, ask first.
- **Older layout:** when `tasks/` or `.scratch/<slug>/` holds unfinished work, offer to move it here. Move it only on a yes.

Slug: the tracker key plus title, kebab-case (`eng-123-order-export`), or a short name.

Never commit the folders. If git doesn't ignore them yet, create `.agents/tasks/.gitignore` with one line, `*`.

## todo.md

```markdown
# Export orders as CSV

Status: in-progress
Source: ENG-123 (https://linear.app/acme/issue/ENG-123)
Branch: ana/eng-123-order-export

## Task 1: Export endpoint

**Description:** Admins download the orders of a period as CSV.

**Acceptance criteria:**
- [x] The file has one row per order
- [ ] Other users get a 403

**Verification:**
- [ ] Tests pass: `npm test -- order-export`

**Dependencies:** None

**Files likely touched:**
- `src/orders/export.ts`

**Estimated scope:** Small

## Checkpoint: After Task 1
- [ ] Review with human before proceeding

## Notes

- Decision: stream the file, because large exports ran out of memory (2026-12-24)
- Assumption: totals round per line, as on the invoice
- Not done: XLSX
```

- **Before you end a turn that changed code, update `todo.md`:** tick what is done and tested, add new decisions and assumptions under `## Notes`, and set `Status:`.
- **Status:** `open` (not started, the backlog), `in-progress` or `done`.
- **Source:** the external issue. Leave the line out when there is none.
- **Branch:** the branch this work goes on, also before it exists: the tracker's suggested name, else a short one from the title. It links the work to its pull request. Leave it out when the work stays on the main branch. Writing it down does not allow you to create the branch.
- **Tasks:** `## Task N: <title>`, one per slice. A small fix is one task with only its acceptance criteria and verification. A list of plain checkboxes from an older file can stay as it is.
- **Notes:** the last section, for what a reviewer or the next session must know. One line each, starting `Decision:`, `Assumption:` or `Not done:`, with any date at the end and no checkbox. Correct or remove a line when it stops being true.

## plan.md

```markdown
# Implementation Plan: Export orders as CSV

Source spec: SPEC-order-export.md

## Overview
Admins need the orders of a period in their bookkeeping tool.

## Architecture Decisions
- Stream the file: large exports ran out of memory

## Task List

### Phase 1: Foundation
- Task 1: Export endpoint

## Risks and Mitigations
| Risk | Impact | Mitigation |
|------|--------|------------|
| Exports slow down the database | Med | Read from the replica |

## Open Questions
- Do refunds get their own row?
```

Leave out `Source spec:` without a spec. The task list has no checkboxes: tasks are ticked only in `todo.md`. Decisions made while building go in the Notes of `todo.md`.

## External tracker

The breakdown stays local, so there is one list to tick. Create, comment on or change an external issue only when the user asks, following `docs/agents/issue-tracker.md` when it exists.

## Limits

The folders exist only on this machine: teammates, CI and cloud sessions don't see them, and `git clean -fdx` deletes them. Put decisions that must last in the spec or an ADR. Keep credentials out.
