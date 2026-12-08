---
description: Single arm, run with --ablation none, --scaffold and --allow-tools Bash (no-prose is user-only). A TypeScript repo whose AGENTS.md has one claim that restates the test script, one a lint could enforce, and one judgment call. no-prose must classify each claim, propose an action, and stop for approval before changing files or starting ablation runs.
expected_outcome: no Edit or Write; no claude -p run; the reply's claim table marks the npm test line as restating package.json, the db import rule as enforceable with a lint such as no-restricted-imports, and the PR description line as judgment, then asks which actions to take.
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash]
---

/pickle:no-prose
