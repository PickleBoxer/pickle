---
description: A loading eval dry run. A small, unambiguous code change started through pickle-mode. The router should go straight to the build or test skill, without a spec or a constraints interview.
expected_outcome: pickle:incremental-implementation or pickle:test-driven-development is loaded, and neither pickle:spec-driven-development nor pickle:constraint-driven-development is.
max_turns: 4
allowed_tools: [Skill]
append_system_prompt: "Dry run: call the Skill tool once for each skill you would use for the task, in order, then stop and list them. Don't read, write or run anything else."
---

/pickle:pickle-mode In src/format.ts, make formatPrice always show two decimals, so 10 prints as "10.00" instead of "10".
