---
name: to-tasks
description: Break a milestone from docs/plan.md (or a feature discussion) into task files in docs/tasks/, each small, testable and with explicit dependencies; optionally publish them as GitHub issues when the user asks. Use when the user says "break this down", "make tasks", "tickets", or after to-plan.
---

# To tasks

## Task files — `docs/tasks/NNN-short-slug.md`

```markdown
# 012. Import a statement for one account

- Status: todo | doing | blocked | done
- Milestone: M1
- Depends on: 010, 011
- Issue: <GitHub URL, only if published>

## Goal
One or two sentences in glossary terms.

## Acceptance criteria
- [ ] Observable, testable statements. "Given … when … then …" where it helps.

## Notes
Links to brief / ADRs / code. Constraints. Decisions this task must NOT make on its own.

## Out of scope
What a reasonable agent might be tempted to do here but must not.
```

Keep an index in `docs/tasks/README.md`: number, title, status, depends on.

## Rules for splitting

1. A task is done in one sitting and reviewed as one diff. If it needs "and" in the title, split it.
2. Prefer slices that keep the system runnable after each task.
3. Every acceptance criterion can be checked by running something or reading a specific output.
4. If writing a task reveals an undecided question, it goes to the user (`grilling`), not into the
   task as your choice. Mark the task `blocked` until it is answered.
5. Number in dependency order; the first task has no unfinished dependencies.

## Steps

1. Show the proposed task list (titles, dependencies, one-line goal) and get the user's OK.
2. Write the files and the index; show the file list.
3. **GitHub issues only on explicit request.** Then confirm `owner/repo`, check `gh auth status`, list
   existing issues to avoid duplicates, create issues in dependency order with the task body, write
   each issue URL back into its task file, and verify by reading the created issues. The task files stay
   the source of truth unless the user decides otherwise (record that decision in the brief).
