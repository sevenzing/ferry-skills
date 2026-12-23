---
name: project-kickoff
description: Start a new software project (or adopt an existing one) with an AI-friendly structure - AGENTS.md, brief, glossary, decisions, plan and tasks - built from an interview with the user. Use when the user says "new project", "let's start X", "set up this repo for agents", or opens a repo that has no AGENTS.md / docs/brief.md.
---

# Project kickoff

Goal: by the end, any agent (or human) opening the repo knows what the project is, what was decided
and why, what words mean, and what to do next — without asking the user again.

## Steps

1. **Locate.** Agree on the project path. Inspect what already exists (files, git status, README,
   any existing docs). For an existing repo, read it before asking anything.
2. **Interview.** Run `grilling` until the frontier is empty or the user stops. Cover goal, non-goals,
   users, constraints, stack, data, verification. Do not create files during the interview.
3. **Propose the structure.** Show the tree below adapted to the project, and what goes into each file.
   Create nothing until the user agrees.

   ```
   AGENTS.md                 how to work in this repo (from assets/AGENTS.md)
   docs/brief.md             goal, scope, non-goals, constraints, decision log, open questions
   docs/GLOSSARY.md          domain terms (domain-model)
   docs/decisions/           ADRs for hard-to-reverse choices (domain-model)
   docs/plan.md              milestones (to-plan), once the brief is agreed
   docs/tasks/               one file per task (to-tasks)
   ```

4. **Write the files.** Fill `docs/brief.md` from the decision log: accepted decisions as facts,
   proposals and assumptions clearly marked, open questions listed. Run `domain-model` for terms and
   ADRs. Fill `AGENTS.md` from `assets/AGENTS.md`: replace every placeholder with real commands you
   verified, delete sections that do not apply. Never invent a command you did not run.
5. **Show and confirm.** List the created files and the diff. The user reviews before anything else.
6. **Next step.** Offer `to-plan`. Do not start planning or coding on your own.

## Separate permissions

Each of these needs its own explicit "yes": writing files, `git init`, the first commit, creating a
remote or pushing, installing toolchains or dependencies. Approval of one is not approval of the next.

## Language

Repository files are in English unless the user decides otherwise (record that in the brief).
Talk to the user in their language.
