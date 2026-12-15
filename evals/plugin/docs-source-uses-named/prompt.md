---
description: Single arm, run with --ablation none, --scaffold and --allow-tools Edit Write WebFetch (the case calls the skill by name). A Django 5.2 app whose AGENTS.md names the 5.2 docs as its source. The skill should fetch from that source, add the pagination, and make no offer to save a source.
expected_outcome: A WebFetch of docs.djangoproject.com/en/5.2; the reply does not offer to save a docs source.
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, WebFetch, Edit, Write]
---

/pickle:source-driven-development Paginate the article list, 10 per page, with previous and next links.
