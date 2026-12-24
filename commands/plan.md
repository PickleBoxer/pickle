---
description: Break work into small verifiable tasks with acceptance criteria and dependency ordering
disable-model-invocation: true
---

Invoke the **planning-and-task-breakdown** skill (Skill tool, `pickle:planning-and-task-breakdown`).

`$ARGUMENTS` may name a tracker issue (key or URL). Read the existing spec (SPEC.md or equivalent) and the relevant codebase sections. Then:

1. Enter plan mode — read only, no code changes
2. Identify the dependency graph between components
3. Slice work vertically (one complete path per task, not horizontal layers)
4. Write tasks with acceptance criteria and verification steps
5. Add checkpoints between phases
6. Present the plan for human review

Record the tasks in `.agents/tasks/<slug>/todo.md` and the plan in `plan.md` beside it, as Output Files in the skill describes. Put the issue, if there is one, in the `Source:` line.

If another folder is still `in-progress`, ask whether to finish it first or make a new folder. Never overwrite another folder's plan or tasks.
