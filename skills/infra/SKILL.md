---
name: infra
description: Read before installing any dependency, runtime, tool, package or service on tachka, before creating a new project, or when something needs root (sudo, apt, docker, ports, domains, firewall). Explains where things live and what goes through a PR to sevenzing/infra.
---

# Infra (tachka)

The source of truth is `docs/layout.md` in github.com/sevenzing/infra. Read it when this
summary is not enough or seems out of date; if they disagree, the doc wins.

## Where things go

- Your workspace (`/home/ferry/.zeroclaw/...`) is your own scratch space.
- A project that has value outside you lives in `/home/ferry/projects/<name>`, even if you created it.
  Ask the user for a name before creating one.
- Never put projects inside `/home/ferry/.zeroclaw`.
- Always write absolute paths (`/home/ferry/...`) in commands, never `~`: the security policy
  checks paths literally and blocks `~/...` as outside the allowed roots.

## Installing things

Decide the layer first:

1. **Project dependency** (a runtime, library or CLI one project uses): install it inside the
   project, without root.
   - Runtimes: `mise use <tool>@<version>` in the project dir (writes `.mise.toml`; run
     `mise trust` if asked). Never install language runtimes globally.
   - Python: `uv init` / `uv add <pkg>` (or `uv venv` + `uv pip install -r requirements.txt` for an
     existing project). No `pip install --user`, no system pip.
   - JavaScript: the project's lockfile (`npm ci`, `npm install <pkg>`).
   - Commit lockfiles when the project is a git repo.
2. **System change** (apt packages, users, firewall, ports, Caddy sites, docker stacks, anything
   that needs root): you can't and must not do it on the server. Prepare a branch and PR in
   sevenzing/infra (clone `git@github.com:sevenzing/infra.git` into `/home/ferry/projects/infra`
   if it isn't there; open the PR with `gh pr create`), explain why in the PR, and tell the user. The user reviews,
   merges and runs Ansible.
3. **A service for a project** (database, background process with a port, a domain): system
   change, so a PR to infra, usually a new stack in `stacks/`.

If you are unsure which layer something is, ask the user before installing anything.

## Limits

- You have no sudo and no docker access. Don't look for workarounds; propose the infra PR instead.
- Secrets: `.env` with mode 600 in the project. Never commit them, never print them.
