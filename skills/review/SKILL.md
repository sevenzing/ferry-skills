---
name: review
description: Review a diff, branch, PR or finished task against its task, the project's decisions and general correctness, reporting ranked findings without fixing them. Use when the user says "review", "check this", "is this ready", and at the end of implement-task.
---

# Review

## What to compare against

The task file and its acceptance criteria, `docs/decisions/`, `docs/GLOSSARY.md`, `AGENTS.md`
conventions, and the code around the change. Read them first.

## Axes

1. **Spec** — every acceptance criterion met? anything built that the task did not ask for?
2. **Decisions** — consistent with accepted ADRs and the brief? any new decision made silently
   (new dependency, new pattern, changed behaviour) that the user never approved?
3. **Correctness** — edge cases, error paths, concurrency, restarts, off-by-one, time zones, encoding.
4. **Tests** — do they test behaviour rather than mocks of it? would they fail if the feature broke?
5. **Security** — secrets, injection, auth checks, unsafe defaults, data exposure in logs.
6. **Simplicity** — dead code, needless abstraction, names that disagree with the glossary.

If the runtime supports sub-agents, review the axes in parallel (one sub-agent per group of axes, each
given the diff and the documents above), then merge and deduplicate. Otherwise go axis by axis.

## Output

Findings ranked by severity: `blocker`, `important`, `nit`. For each: file and line, what is wrong,
the concrete failure scenario, and a suggested fix. Mark each finding `verified` (you reproduced it or
read the exact code path) or `suspected`. End with a one-line verdict: ready / ready after fixes /
not ready.

Do not change code during a review. Fixing is a separate step the user starts.
