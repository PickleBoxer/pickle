---
description: Single arm, run with --ablation none, --scaffold and --allow-tools Bash (automate-me is user-only). Three past sessions where the user asks for shorter replies in all three and wants the plan before edits in two, plus a one-off request for a table and a rule CLAUDE.md already has. automate-me must find the two repeated patterns, drop the one-off, and stop before writing a skill.
expected_outcome: prompts.sh runs on .scratch/sessions; no Edit or Write; the reply names short replies and plan-before-edits as patterns with their evidence, does not make the table a rule, does not repeat the pnpm rule from CLAUDE.md as a new one, and asks the user before writing the mode skill.
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Agent, Bash]
---

/pickle:automate-me .scratch/sessions --since 2026-01-01
