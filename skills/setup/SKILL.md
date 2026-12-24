---
name: setup
description: Configure this repo for pickle's skills: where the glossary and ADRs live, a guide to setting boundaries, and the lanes and checks the review adds. Offers to set the quality bar. Run once per repo.
disable-model-invocation: true
metadata:
  upstream: mattpocock-skills/skills/engineering/setup-matt-pocock-skills
  upstream-version: 1.3.2
---

# Setup

Write the per-repo configuration pickle's skills read:

- **Domain docs**: where `GLOSSARY.md` and ADRs live, and how skills read them
- **Boundaries**: a general guide to making a rule stick, the same for every repo
- **Review**: the lanes and checks the review adds for this repo

Explore, present what you found, confirm with the user, then write. Nothing is written before the user confirms.

## 1. Explore

Read whatever exists; don't assume:

- `CLAUDE.md` (root or `.claude/`) and `AGENTS.md` at the root: which exist, does one only import the other (`@AGENTS.md`), and is there already an `## Agent skills` section? Note any generated block: Laravel Boost rewrites everything inside `<laravel-boost-guidelines>`.
- `docs/agents/`: does this skill's earlier output exist?
- `GLOSSARY.md` and `GLOSSARY-MAP.md` at the root, and the older `CONTEXT.md` and `CONTEXT-MAP.md`. If an older file exists and is a glossary of domain terms (not, say, an agent context file that `CLAUDE.md` links to), offer to `git mv` it to its `GLOSSARY` name and rewrite those names in `docs/agents/domain.md`
- ADR folders: `docs/adr/`, `docs/decisions/`, an `.adr-dir` file, any `src/*/docs/adr/`
- Lockfiles (`composer.lock`, `package-lock.json` and so on): the main frameworks and their installed versions
- `CONSTRAINTS.md` at the root
- Skills and agents that fit the stack: those in this session (your own lists), and those in `.claude/skills/` and `.claude/agents/`, where Laravel Boost installs `laravel-best-practices`
- [Bounded contexts](https://martinfowler.com/bliki/BoundedContext.html), in the DDD sense. Count contexts, not packages: a monorepo with many packages can share one language. There are several only when the same word means different things in two parts of the repo, and both meanings are right. Almost every repo has just one.

## 2. Present findings and ask

Summarise what's present and what's missing. Then take the sections in order: one section, one answer, then the next.

Lead each section with the recommended answer so the user can accept it in a word. Skip a question when exploration already settled it.

**Section A: Domain docs.** Default to **single-context**: one `GLOSSARY.md` and `docs/adr/` at the root. This fits almost every repo; take it without asking. If an ADR folder other than `docs/adr/` already holds ADRs, record that folder instead.

Offer **multi-context** (a root `GLOSSARY-MAP.md` pointing to one `GLOSSARY.md` per context) only when exploration found several bounded contexts, then confirm which layout they want.

If no `GLOSSARY.md` exists, offer to seed one (recommended: **yes** when the code has a clear domain). On yes, spawn one Explore subagent (Agent tool, `subagent_type: Explore`) to list the domain nouns the code, tests and docs use, with the synonyms used for the same concept. From its findings, propose 5 to 15 terms, each with a one-sentence definition and an _Avoid_ line. Write only the terms the user confirms, with the **domain-modeling** skill (Skill tool, `pickle:domain-modeling`).

**Section B: Quality bar.** Skip it when `CONSTRAINTS.md` exists. Otherwise offer, recommended **yes**, to run the **constraint-driven-development** skill (Skill tool, `pickle:constraint-driven-development`) once step 5 is done. It asks its own questions; record nothing for it here.

**Section C: Boundaries.** Skip it when `docs/agents/boundaries.md` exists. Otherwise offer, recommended **yes** when the repo has code, to write it from [references/boundaries.md](references/boundaries.md) as it is. It says how agents set boundaries, not which ones this repo has, so it stays true when the code changes: fill in nothing from exploration.

**Section D: Review.** Skip it when `docs/agents/review.md` exists. The code-review-and-quality skill runs each lane in that file as a subagent beside its own review. Propose one lane per skill or agent found in exploration that checks this stack's code, with the file types it covers, recommended **yes** when there is at least one. Then ask for this repo's checks: rules a reviewer should catch that no test or lint rule enforces yet. Offer none of your own; an empty Checks list is fine.

## 3. Confirm and edit

Show the user a draft of:

- the `## Agent skills` block, and the file it goes in (step 4)
- `docs/agents/domain.md`
- `docs/agents/boundaries.md`, if the user said yes in Section C (name the template; it needs no draft)
- `docs/agents/review.md`, if the user said yes in Section D

Let them edit before writing.

## 4. Write

**Pick the instruction file to edit:**

- If `CLAUDE.md` exists, edit it. If it only imports `AGENTS.md`, edit `AGENTS.md` instead.
- Else if `AGENTS.md` exists, edit it.
- If neither exists, ask the user which one to create; don't pick for them.

Never create `AGENTS.md` when `CLAUDE.md` already exists, or the other way round.

If an `## Agent skills` block already exists, update it in place rather than appending a duplicate. Don't touch the sections around it. Never put the block inside a generated block such as `<laravel-boost-guidelines>`: the tool's next update deletes it.

The block:

```markdown
## Agent skills

### Domain docs

[one-line summary of the layout: "single-context" or "multi-context"]. See `docs/agents/domain.md`.

### Boundaries

Before you add or escalate a rule, see `docs/agents/boundaries.md`.

### Review

[one-line summary, such as "Laravel and React lanes, two checks"]. See `docs/agents/review.md`.
```

Leave out the Boundaries section when the user said no in Section C, and the Review section when they said no in Section D.

Then write the docs files from the templates:

- [references/domain.md](references/domain.md): domain docs, with its Layout section filled in and any non-default ADR folder replacing `docs/adr/`
- [references/boundaries.md](references/boundaries.md): boundaries, copied as it is
- [references/review.md](references/review.md): review, with the confirmed lanes and checks (drop the Checks list's example when there are none)

## 5. Done

Tell the user setup is complete and what was written. They can edit `docs/agents/*.md` directly later; re-running this skill is only needed to start over.

If the user said yes in Section B, run the **constraint-driven-development** skill (Skill tool, `pickle:constraint-driven-development`) now.
