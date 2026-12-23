---
name: to-plan
description: Turn an agreed brief (or a feature discussion) into docs/plan.md - a short sequence of milestones, each a thin end-to-end slice that can be demonstrated. Use after project-kickoff, when the user says "make a plan", "how do we build this", or before starting a feature bigger than one task.
---

# To plan

## Inputs

Read `docs/brief.md`, `docs/GLOSSARY.md`, `docs/decisions/` and the code that exists. If the brief has
open questions that block planning, run `grilling` on those first.

## Shape of a good plan

- **Milestones are vertical slices.** Each one goes through every layer it needs (input → logic →
  storage → output) and ends in something the user can run or see. Avoid "M1: database, M2: API, M3: UI".
- **The first milestone is the thinnest path that proves the riskiest assumption** (a tracer bullet),
  not the easiest part.
- **Each milestone states how it is verified**: a command, a demo script, a measurable check.
- 3-7 milestones. If you need more, the scope is too big: say so and propose cutting.

## `docs/plan.md`

```markdown
# Plan

## M1. <outcome in user terms>
- Proves: <the risk or assumption this retires>
- Demo / done when: <command or observable result>
- Includes: <bullets>
- Not yet: <what is deliberately left for later>
- Open decisions: <link to brief entries, or "none">

## Risks
- <risk> → <mitigation or the milestone that retires it>
```

## Steps

1. Draft the plan and show it in the conversation, with the reasoning for the order.
2. Point out every place where you had to assume something; those are questions, not choices.
3. Write `docs/plan.md` after the user approves. Then offer `to-tasks` for the first milestone only —
   later milestones get broken down when they are next, because the first one will teach you things.
