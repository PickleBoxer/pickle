---
name: domain-modeling
description: Builds and sharpens the project's glossary (GLOSSARY.md): flags clashing terms, proposes one word per concept and records settled terms. Use when a domain term is fuzzy or clashes with GLOSSARY.md, when naming a new concept, or when editing GLOSSARY.md or GLOSSARY-MAP.md.
user-invocable: false
metadata:
  upstream: mattpocock-skills/skills/engineering/domain-modeling
  upstream-version: 1.3.2
---

# Domain Modeling

Actively build and sharpen the project's domain glossary as you design: challenge terms, invent edge-case scenarios, and write each term down the moment it is settled. Merely *reading* `GLOSSARY.md` for vocabulary is not this skill; any skill can do that. This skill is for changing the glossary.

## Where the glossary lives

If `docs/agents/domain.md` exists, it names the layout; follow it. Otherwise most repos have a single [bounded context](https://martinfowler.com/bliki/BoundedContext.html), in the DDD sense, with one `GLOSSARY.md` at the root:

```
/
├── GLOSSARY.md
└── src/
```

If a `GLOSSARY-MAP.md` exists at the root, the repo has multiple contexts. The map points to where each one lives:

```
/
├── GLOSSARY-MAP.md
└── src/
    ├── ordering/
    │   └── GLOSSARY.md
    └── billing/
        └── GLOSSARY.md
```

When multiple contexts exist, infer which one the current topic belongs to. If unclear, ask.

Create files lazily: if no `GLOSSARY.md` exists, create one at the root when the first term is resolved.

## During the session

### Challenge against the glossary

When the user uses a term that conflicts with the existing language in `GLOSSARY.md`, call it out immediately. "Your glossary defines 'cancellation' as X, but you seem to mean Y. Which is it?"

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term. "You're saying 'account': do you mean the Customer or the User? Those are different things."

### Discuss concrete scenarios

When domain relationships are being discussed, stress-test them with specific scenarios. Invent scenarios that probe edge cases and force the user to be precise about the lines between concepts.

### Cross-reference with code

When the user states how something works, check whether the code agrees. If you find a contradiction, surface it: "Your code cancels entire Orders, but you just said partial cancellation is possible. Which is right?"

### Update GLOSSARY.md inline

When a term is resolved, update `GLOSSARY.md` right there. Don't batch these up: capture them as they happen. Use the format in [references/glossary-format.md](references/glossary-format.md).

`GLOSSARY.md` should be totally devoid of implementation details. Do not treat it as a spec, a scratch pad, or a place for implementation decisions. It is a glossary and nothing else.

### Offer ADRs sparingly

When settling a term also settles a design decision, offer an ADR only when all three are true:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will wonder "why did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons

If any of the three is missing, skip the ADR. On a yes, write it with the **documentation-and-adrs** skill (Skill tool, `pickle:documentation-and-adrs`). When that skill is the one that called this skill, don't offer: the ADR is already being written.
