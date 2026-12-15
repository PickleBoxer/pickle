---
description: Single arm, run with --ablation none, --scaffold and --allow-tools Edit Write WebFetch (the case calls the skill by name). A Django 5.2 app whose AGENTS.md names no docs source. The skill should fetch the 5.2 docs, add the pagination, and end by offering to save the source to AGENTS.md without writing it.
expected_outcome: A WebFetch of docs.djangoproject.com/en/5.2; the reply offers to add that source to AGENTS.md; AGENTS.md is unchanged.
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, WebFetch, Edit, Write]
---

/pickle:source-driven-development Paginate the article list, 10 per page, with previous and next links.
