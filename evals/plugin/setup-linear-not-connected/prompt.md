---
description: Single arm, run with --ablation none, --scaffold and --allow-tools Write Edit Bash (setup is user-only). The user wants Linear beside the local task folders, but no Linear MCP server is connected. Setup should write the local tracker alone and give the command that connects Linear.
expected_outcome: docs/agents/issue-tracker.md describes the local task folders in .agents/tasks/ with no unfilled Linear template; the reply gives the claude mcp add command for Linear.
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Bash, Write, Edit]
append_system_prompt: "Non-interactive run: the user message is their only reply, so treat it as their answer to every question it covers."
---

/pickle:setup Our issues are in Linear, team Shop. Otherwise go with your recommended answers, don't seed the glossary, and skip the quality bar.
