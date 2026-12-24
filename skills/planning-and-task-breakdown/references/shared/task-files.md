# Task files

The plan and tasks of one piece of work live in one folder, `.agents/tasks/<slug>/` at the root of the checkout. The skill or instructions that sent you here say which work needs one.

```
todo.md    always: where the work stands
plan.md    for planned work: design decisions, risks and open questions reviewer or the next session must know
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

**Notes:**

- The file starts with a BOM, or Excel breaks the accents

## Checkpoint: After Task 1

- [ ] Full test suite passes. Now 1 failure, also on the main branch
- [ ] Review with human before proceeding
```

- **Before you end a turn that changed code, update both files:** tick what is done and tested, set `Status:`, and record new decisions, deviations, assumptions and skipped work.
- **Status:** `open` (not started, the backlog), `in-progress` or `done`.
- **Source:** the external issue. Leave the line out when there is none.
- **Branch:** the branch this work goes on, also before it exists: the tracker's suggested name, else a short one from the title. It links the work to its pull request. Leave it out when the work stays on the main branch. Writing it down does not allow you to create the branch.
- **Tasks:** `## Task N: <title>`, one per slice. A small fix is one task with only its acceptance criteria and verification. A list of plain checkboxes from an older file can stay as it is.
- **Notes in a task:** details that matter only for that task. Leave them out when there are none.
- **Without a `plan.md`:** end with a `## Notes` section, one line each, starting `Decision:`, `Deviation:`, `Assumption:` or `Not done:`. When it grows past about five lines, make a `plan.md` and move them there.

## plan.md

```markdown
# Implementation Plan: Export orders as CSV

Source spec: SPEC-order-export.md

## Overview

Admins need the orders of a period in their bookkeeping tool.

## Facts

- The largest shop has 400,000 orders a year (production, 2026-12-24)

## Architecture Decisions

- Stream the file: large exports ran out of memory

## Deviations

- Semicolons instead of the commas in the issue: Excel here expects them (agreed with Ana, 2026-12-24)

## Assumptions

- Totals round per line, as on the invoice

## Task List

### Phase 1: Foundation

- Task 1: Export endpoint

## Risks and Mitigations

| Risk                           | Impact | Mitigation            |
| ------------------------------ | ------ | --------------------- |
| Exports slow down the database | Med    | Read from the replica |

## Open Questions

- Do refunds get their own row?

## Not done

- XLSX: nobody asked for it yet
```

- **Facts:** what you checked, with the source and date.
- **Architecture Decisions:** also the ones made while building.
- **Deviations:** changes from the issue or spec, with the reason, the date and who agreed.
- **Assumptions:** what nobody confirmed yet. Once confirmed, make it a fact or a decision.
- **Not done:** work left out on purpose.

Only the Overview is always there: leave out empty sections, and `Source spec:` without a spec. The task list has no checkboxes: tasks are ticked only in `todo.md`.

## Keep them short

- **Write each fact once,** in one of the two files. Correct or remove a line when it stops being true, instead of adding a newer one.
- **No progress log.** A ticked box says it is done and tested, and git has the commits. A check that fails stays an open checkbox with the reason.

## External tracker

The breakdown stays local, so there is one list to tick. Create, comment on or change an external issue only when the user asks, following `docs/agents/issue-tracker.md` when it exists.

## Limits

The folders exist only on this machine: teammates, CI and cloud sessions don't see them, and `git clean -fdx` deletes them. Put decisions that must last in the spec or an ADR. Keep credentials out.
