#!/usr/bin/env bash
# Install or refresh every skill from this repo and from sources.txt into ZeroClaw.
# Run as the agent's user on tachka:  ~/ferry-skills/scripts/sync-skills.sh [--no-pull]
#
# `zeroclaw skills install` copies (and audits) a skill, so updates need a reinstall:
# each local skill is removed by name (its directory name) and installed again.
set -uo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
zc="${ZEROCLAW_BIN:-zeroclaw}"
# Skills reach an agent only through its skill bundle; without --agent/--bundle they land in the
# global dir, which `skills list` shows but the agent never loads.
if [[ -n "${ZEROCLAW_BUNDLE:-}" ]]; then target=(--bundle "$ZEROCLAW_BUNDLE"); else target=(--agent "${ZEROCLAW_AGENT:-ferry}"); fi
failed=0

command -v "$zc" >/dev/null || { echo "zeroclaw not found (set ZEROCLAW_BIN)" >&2; exit 1; }

if [[ "${1:-}" != "--no-pull" ]] && git -C "$repo" rev-parse --git-dir >/dev/null 2>&1; then
  git -C "$repo" pull --ff-only --quiet || echo "warning: git pull failed, using the local copy" >&2
fi

install_dir() {  # $1 = directory containing SKILL.md
  local dir="$1" name
  name="$(basename "$dir")"
  { "$zc" skills remove "$name" "${target[@]}" || "$zc" skills remove "$name"; } >/dev/null 2>&1 || true
  if "$zc" skills install "${target[@]}" "$dir"; then
    echo "ok    $name  ($dir)"
  else
    echo "FAIL  $name  ($dir)" >&2
    failed=$((failed + 1))
  fi
}

install_tree() {  # a skill dir, or a dir of skill dirs
  local src="$1" d
  if [[ -f "$src/SKILL.md" ]]; then
    install_dir "$src"
    return
  fi
  local found=0
  for d in "$src"/*/; do
    [[ -f "$d/SKILL.md" ]] || continue
    install_dir "${d%/}"
    found=1
  done
  [[ $found -eq 1 ]] || echo "warning: no SKILL.md under $src" >&2
}

# 1. Skills that live in this repo.
install_tree "$repo/skills"

# 2. Extra sources.
while IFS= read -r line || [[ -n "$line" ]]; do
  line="${line%%#*}"
  line="$(echo "$line" | xargs)"   # trim
  [[ -z "$line" ]] && continue
  case "$line" in
    http://*|https://*|git@*)
      if "$zc" skills install "${target[@]}" "$line"; then echo "ok    $line"; else echo "FAIL  $line" >&2; failed=$((failed + 1)); fi
      ;;
    *)
      if [[ -d "$line" ]]; then install_tree "$line"; else echo "skip  $line (not found)" >&2; fi
      ;;
  esac
done < "$repo/sources.txt"

# agent/AGENTS.md -> the agent's workspace (short standing instructions, loaded every turn).
workspace="${ZEROCLAW_WORKSPACE:-$HOME/.zeroclaw/agents/${ZEROCLAW_AGENT:-ferry}/workspace}"
if [[ -f "$repo/agent/AGENTS.md" ]]; then
  if [[ -d "$workspace" ]]; then
    if cmp -s "$repo/agent/AGENTS.md" "$workspace/AGENTS.md"; then echo "same  AGENTS.md"
    else install -m 0644 "$repo/agent/AGENTS.md" "$workspace/AGENTS.md" && echo "ok    AGENTS.md -> $workspace"; fi
  else
    echo "skip  AGENTS.md ($workspace not found; set ZEROCLAW_WORKSPACE)" >&2
  fi
fi

echo
"$zc" skills list || true
[[ $failed -eq 0 ]] || { echo "$failed skill(s) failed to install" >&2; exit 1; }
