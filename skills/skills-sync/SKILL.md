---
name: skills-sync
description: Update ferry's own skills from the ferry-skills repo and its sources.txt. Use when the user says "update your skills", "sync skills", "pull new skills", or after they mention changing a skill in ferry-skills or in a project like rsifter.
---

# Skills sync

Skills come from `/home/ferry/ferry-skills` (clone of `git@github.com:sevenzing/ferry-skills.git`):
`skills/` in that repo, plus every source listed in its `sources.txt`.

1. Show what will change: `git -C /home/ferry/ferry-skills fetch` and `git -C /home/ferry/ferry-skills log --oneline HEAD..origin/main`,
   plus any edits under the paths in `sources.txt` if you know of them.
2. Run `/home/ferry/ferry-skills/scripts/sync-skills.sh`. It pulls, then reinstalls each skill.
3. Report the result in one short list: installed, failed (with the error), skipped sources.

Do not edit skill files on the server to fix them. Propose the change, and after the user agrees,
make it in the repo the skill comes from (ferry-skills or the project), as a commit the user reviews.
Adding a new entry to `sources.txt` is the user's decision, because skills from outside run with
ferry's permissions.
