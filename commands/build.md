---
description: Implement tasks incrementally — build, test, verify, commit. Add "auto" to run the whole plan in one approved pass.
disable-model-invocation: true
---

Invoke the **incremental-implementation** skill (Skill tool, `pickle:incremental-implementation`) alongside the **test-driven-development** skill (Skill tool, `pickle:test-driven-development`).

## Modes

- **`/pickle:build`** — implement the *next* pending task, then stop (careful, one slice at a time).
- **`/pickle:build auto`** — generate the plan if needed, get a single approval, then implement *every* task without stopping between them.

`$ARGUMENTS` selects the mode. Treat `auto` (canonical) or `all` as autonomous mode; anything else (or empty) is the default single-task mode. Any other word is the slug of a task folder. Note: autonomous mode is not faster *per task* — it runs the same test-driven loop — it only removes the human stepping *between* tasks.

## Task folder

Tasks live in `.agents/tasks/<slug>/`, as `${CLAUDE_PLUGIN_ROOT}/references/task-folder.md` describes. `plan.md` and `todo.md` below mean the files in the selected folder:

- With a slug: that folder.
- Without one: the only folder whose `todo.md` says `Status: in-progress`, or else the only `open` one. If several match, list them and ask.
- No match in a linked worktree: look in the main checkout, as the reference describes.

Set the status to `in-progress` when you start and `done` when every task is checked off. The folder is kept out of git, so never stage it.

## Default: one task

Pick the next unchecked task from `todo.md`. Then:

1. Read the task's acceptance criteria
2. Load relevant context (existing code, patterns, types)
3. Write a failing test for the expected behavior (RED)
4. Implement the minimum code to pass the test (GREEN)
5. Check for regressions per the repository's or user's test policy: the full suite, unless the policy defers it
6. Run the build to verify compilation
7. Commit with a descriptive message
8. Check the task off in `todo.md` and stop

## Autonomous: the whole plan (`/pickle:build auto`)

Use this once a spec exists and you want to collapse plan + build into one run. It removes the manual stepping between tasks — **not** the verification. Every task still earns a passing test and its own commit.

1. **Require a spec.** Look only for a spec at a known path: `SPEC.md` at the repo root, a root-level `SPEC-<change>.md` delta spec (per the Spec Evolution section of the **spec-driven-development** skill (Skill tool, `pickle:spec-driven-development`) — when one exists and the run is building that follow-up change, it takes precedence over `SPEC.md`; if there are several, use the one whose `Status:` line is not `implemented`, and if more than one remains, ask which change to build), `docs/SPEC.md`, or a file under `spec/`. A README or arbitrary doc does **not** count. If none exists, stop and tell the user to run `/pickle:spec` first — do not invent requirements.
2. **Establish a clean baseline.** Run `git status --porcelain`. If there are uncommitted changes outside the expected planning artifacts (`SPEC.md`, root-level `SPEC-*.md`, `docs/SPEC.md`, `spec/*`), stop and ask the user to commit, stash, or confirm how to handle them. Autonomous per-task commits must not absorb unrelated local work, or the clean-rollback guarantee breaks.
3. **Plan if needed.** If no task folder that is still `open` or `in-progress` has a `plan.md` for the spec from step 1, invoke the **planning-and-task-breakdown** skill (Skill tool, `pickle:planning-and-task-breakdown`) to generate one, and record the spec it was generated from as a `Source spec: <path>` line at the top of the plan (e.g. `Source spec: SPEC-ocr.md`). Reuse an existing plan only when its `Source spec:` line matches that spec. If the user named a slug and its plan does not match, or has no `Source spec:` line, stop and ask; never silently execute a plan generated from a different spec.
4. **Single checkpoint.** Present the full plan and wait for an unambiguous affirmative (e.g. "approve", "go", "yes"). Treat hedged responses ("looks reasonable", "I guess") as **not** approved. This is the only human gate — after approval, run autonomously.
5. **Execute every task in dependency order.** Use each task's declared dependencies; if they aren't explicit, execute in the order the plan lists them. For each task, run the full default loop above (RED → GREEN → regression → build → commit → mark complete). Stage only the files that task touched — never `git add -A` blindly — and make one commit per task so any point is a clean rollback.
6. **Stop and ask the user** (do not push through) when:
   - a test can't be made to pass or the build breaks without an obvious fix → follow the **debugging-and-error-recovery** skill (Skill tool, `pickle:debugging-and-error-recovery`)
   - the spec is ambiguous, or a task needs a decision the spec doesn't cover
   - a task is high-risk or irreversible — auth/permission changes, destructive data migrations, payments, deletions, deploys, anything touching secrets, **or anything you can't undo with `git revert`** → follow the **doubt-driven-development** skill (Skill tool, `pickle:doubt-driven-development`) and get explicit sign-off before continuing

   After the user resolves a blocker, they re-invoke `/pickle:build auto` — it resumes from the next pending task.
7. **Summarize at the end:** tasks completed, tests added, commits made, and anything skipped, flagged, or left for the user.

If any step fails, follow the **debugging-and-error-recovery** skill (Skill tool, `pickle:debugging-and-error-recovery`).
