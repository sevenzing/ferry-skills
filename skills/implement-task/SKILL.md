---
name: implement-task
description: Implement one task from docs/tasks/ end to end - read the context, build in small tested steps, delegate bounded work to a sub-agent when the runtime supports it, verify against acceptance criteria, and update the task. Use when the user says "do task 012", "implement this", "next task".
---

# Implement a task

## Before writing code

1. Read `AGENTS.md`, the task file, everything it links (brief entries, ADRs), and the glossary.
2. Check dependencies are `done`. If not, say so and stop.
3. Preflight the toolchain on the machine you will actually run on: versions of the language,
   package manager, and that the test command from `AGENTS.md` runs. If something is missing, report
   the exact gap and ask whether to install it. Do not use temporary or private workarounds.
4. Write a 3-6 line approach. If it requires any choice not recorded (a dependency, a data shape, an
   API, a behaviour), ask the user first with options and a recommendation (`grilling` format).
5. Set the task `Status: doing`.

## While building

- Small steps. Where there is a test seam, write the failing test first, then the code.
- Stay inside the task. Anything else you notice → propose a new task, don't fix it on the way.
- If you discover the task is wrong or bigger than it looks, stop and tell the user; don't silently
  redefine it.
- Use glossary terms for names. No secrets in code, logs or prompts.

## Delegating to a sub-agent

Only if the runtime supports it and the piece is well bounded (a module, a test suite, a migration).
Give the sub-agent: the task file, the relevant ADRs and glossary entries, exact acceptance checks, the
commands to run, the files it may touch, and the instruction to stop and report on missing
prerequisites or undecided questions instead of working around them.
Treat the result as unverified: read the diff, run the checks yourself.

## Done means verified

1. Run tests, linters, build from `AGENTS.md`. Fix what you broke.
2. Go through the acceptance criteria one by one and tick only those you actually checked; say how.
3. Run `review` on the diff for anything non-trivial.
4. Update the task file (status, notes on what changed), the glossary or an ADR if this task produced
   one (via `domain-model`, with the user's approval), and `docs/tasks/README.md`.
5. Report: what changed, what you ran and the results, what is left or risky.

Commit, push, deploy and long-running or paid runs each need their own explicit approval.
