# <Project name>

<One paragraph: what this is, for whom, and the current stage.>

## Read first

- `docs/brief.md` — goal, scope, non-goals, decision log, open questions
- `docs/GLOSSARY.md` — domain terms; use them exactly in code, docs and tasks
- `docs/decisions/` — ADRs; do not contradict an accepted one without asking
- `docs/plan.md` and `docs/tasks/` — what is being built and in what order

## Commands

<Only commands that were actually run and work. Delete what does not apply.>

- Setup: `<command>`
- Run: `<command>`
- Test: `<command>`
- Lint / format: `<command>`
- Build: `<command>`

## Layout

<Top-level directories and what lives where, one line each.>

## How to work here

1. **The owner decides.** When a task needs a choice that is not recorded in the brief or an ADR
   (library, data shape, API, behaviour, naming), stop and ask with options and a recommendation.
   Do not pick silently.
2. **Challenge when it matters.** If a request contradicts a recorded decision or looks expensive to
   undo, say so with the concrete risk before doing it. One objection, then follow the owner's call.
3. **Stay in scope.** One task at a time. Unrelated improvements become proposed tasks in `docs/tasks/`,
   not drive-by changes.
4. **Verify, then report.** Run the tests and checks above before saying something works. Report what
   you ran and what you did not.
5. **Keep docs true.** New domain term → glossary. Hard-to-reverse decision by the owner → ADR.
   Task status changes → its task file.
6. **Separate permissions.** Committing, pushing, deploying, deleting data and running paid or
   long-running jobs each need explicit approval.
7. **No secrets in the repo.** Use environment variables; never print `.env` contents.

## Conventions

<Language, style, commit message format, branch naming — only what the owner decided.>
