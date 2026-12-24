# ferry-skills

Skills for **ferry**, my agent (ZeroClaw on tachka). Plain [Agent Skills](https://agentskills.io)
folders (`skills/<name>/SKILL.md`), so Claude Code and other agents can use them too.

## The idea

When I start a project I want it to end up AI-friendly: written decisions, a glossary, a plan and
small tasks, so any agent can pick it up. And I want the agent to **ask, not decide** — every
consequential choice is mine, and the agent attacks my choices when they look wrong instead of
quietly going along.

## Skills

| Skill | Use it for |
|---|---|
| `grilling` | Interview in rounds until every consequential decision is made by me. The base of the others. |
| `challenge` | Devil's advocate: attack a decision or plan, steelman alternatives, verify facts. Also kicks in on its own when a request contradicts a recorded decision. |
| `domain-model` | `docs/GLOSSARY.md` and ADRs in `docs/decisions/`. |
| `project-kickoff` | New project or adopting a repo: interview → `AGENTS.md`, brief, glossary, decisions. |
| `to-plan` | Brief → `docs/plan.md`: milestones as thin end-to-end slices. |
| `to-tasks` | Milestone → `docs/tasks/NNN-*.md`; GitHub issues only when asked. |
| `implement-task` | One task end to end, sub-agents for bounded pieces, verified against acceptance criteria. |
| `review` | Ranked findings on spec, decisions, correctness, tests, security, simplicity. |
| `skills-sync` | ferry updates its own skills from this repo. |
| `infra` | How tachka is laid out: where projects go, mise/uv for project dependencies, a PR to sevenzing/infra for anything that needs root. |
| `my-money` | Expenses in Actual Budget: bank statement imports, cash entries, category review, money questions. Needs the `/home/ferry/projects/my-money` project on the server. |

`agent/AGENTS.md` is ferry's own standing instructions (a few lines, loaded every turn). `sync-skills.sh`
copies it into the agent's workspace. Keep it tiny; everything else belongs in a skill.

Typical flow: `project-kickoff` → `to-plan` → `to-tasks` → `implement-task` → `review`, with
`grilling` and `challenge` whenever a decision comes up.

Project layout these skills create and rely on:

```
AGENTS.md            how to work in the repo (template: skills/project-kickoff/assets/AGENTS.md)
docs/brief.md        goal, scope, decision log, open questions
docs/GLOSSARY.md     domain terms
docs/decisions/      ADRs
docs/plan.md         milestones
docs/tasks/          one file per task + README.md index
```

## Install

On tachka, as `ferry`:

```bash
git clone git@github.com:sevenzing/ferry-skills.git ~/ferry-skills
~/ferry-skills/scripts/sync-skills.sh
```

`sources.txt` lists extra skills that live elsewhere (e.g. rsifter's own skills next to its code).

Claude Code on a laptop: `ln -s ~/path/to/ferry-skills/skills/* ~/.claude/skills/`.

## Credits

The workflow is inspired by [mattpocock/skills](https://github.com/mattpocock/skills) (MIT):
grilling interviews, glossary + ADRs, specs to tickets, sub-agent reviews. These skills are written
from scratch around a stricter rule: the agent never makes the owner's decisions.
