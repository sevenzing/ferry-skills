---
name: domain-model
description: Keep a project's shared language and hard decisions written down - docs/GLOSSARY.md for domain terms and docs/decisions/ for ADRs. Use when a domain term is introduced or used ambiguously, when the user settles a hard-to-reverse decision, after grilling, or when you need to check whether something was already decided.
---

# Domain model: glossary and decisions

Two files are the project's memory for any agent that comes later. Keep them short and true.

## Glossary — `docs/GLOSSARY.md`

Only domain terms (what the product is about), not tech jargon.

```markdown
## Statement
A file exported by a bank covering one account and a date range. Not the same as a *transaction*.
Avoid: "export", "report".
```

Rules:

1. When the user uses a word that is not in the glossary, or uses a glossary word in a different sense,
   ask which meaning they intend before going on. Ambiguous words produce ambiguous code.
2. One term per concept. List rejected synonyms under `Avoid:` so code, docs and tasks use one name.
3. Code, tasks and docs use glossary terms exactly. When a term changes, update the glossary first,
   then mention the rename to the user (code renames are a task, not a side effect).
4. You propose entries; the user approves definitions. Mark unapproved ones `(proposed)`.

## Decisions (ADRs) — `docs/decisions/NNNN-short-title.md`

Write an ADR only when all three hold: hard to reverse, surprising without context, and chosen among
real alternatives. Everything else lives in `docs/brief.md`.

```markdown
# 0003. SQLite as the only store

- Status: accepted (decided by the user, 2026-12-23) | proposed | superseded by 0007
- Context: what forced a decision, constraints, numbers.
- Options: each real alternative with its main trade-off (include the ones `challenge` raised).
- Decision: what was chosen, in one paragraph.
- Consequences: what this makes easy, what it makes hard, risks the user accepted.
```

Rules:

1. `accepted` means the user decided. If you are writing down your own suggestion, it is `proposed`.
2. Never edit an accepted ADR to say something else. Supersede it with a new one and link both ways.
3. Before proposing a change, search `docs/decisions/` for an existing decision on the topic and quote it.
4. Number sequentially; keep titles short and specific.

## Check before you write

Read the existing glossary and decisions first, show the user the entries you intend to add or change,
and write them after they agree.
