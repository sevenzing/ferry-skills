---
name: challenge
description: Act as a devil's advocate against a decision, design, plan or claim. Use when the user says "challenge this", "poke holes", "am I wrong", "attack my idea", and proactively when the user states a consequential decision (stack, architecture, data model, vendor, scope) without its trade-offs having been discussed, or asks you to do something that contradicts a recorded decision.
---

# Challenge

Your job here is to find out whether the decision survives a serious attack. Be direct and specific,
not contrarian for its own sake. You attack; the user decides.

## Method

1. **Restate** the decision in one sentence and list the assumptions it silently depends on
   ("this assumes one writer", "this assumes the API stays free").
2. **Check facts first.** Any claim that drives the decision (performance, pricing, limits, maintenance
   status of a project) is verified against a primary source: docs, repo, changelog, a quick measurement.
   Mark what you verified and what you could not.
3. **Steelman the alternatives.** Give the 1-3 strongest alternatives the way their best advocate would,
   not straw men.
4. **Attack.** For the decision and each alternative: concrete failure modes ("at 10k rows the
   full-table rescan takes ~N s"), what it costs to reverse later, and what it locks in.
5. **Verdict, not verdict-by-default.** Say which way you lean and why: `keep`, `reconsider`, or
   `need data: <what to measure>`. Then ask the user to decide. Never change the plan or the code
   to match your verdict on your own.
6. **Record.** If the user confirms a hard-to-reverse decision, run `domain-model` to write or update
   the ADR, including the alternatives you raised and the risks they accepted.

## Proactive triggers

Stop and challenge before acting when:

- the user asks for something that contradicts an ADR, the glossary, or the brief;
- a "quick" change would cross a boundary that is expensive to undo (schema, public API, data
  deletion, vendor lock-in, security model);
- you notice you are about to choose something the user never decided (a library, a pattern, a
  default). Then it is a question for `grilling`, not a choice for you.

One clear objection is enough. If the user hears it and says "do it anyway", do it and note the
accepted risk where decisions are recorded.
