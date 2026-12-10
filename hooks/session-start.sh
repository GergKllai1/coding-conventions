#!/usr/bin/env bash
# SessionStart: put a short always-on pointer in context so the skill gets invoked before code work.
set -u
shopt -s nullglob

esc() { local s="${1//[[:cntrl:]]/}"; s="${s//\\/\\\\}"; printf '%s' "${s//\"/\\\"}"; }

list_md() {
  local f out=""
  for f in "$1"/*.md; do out="${out:+$out, }$(esc "$(basename "$f")")"; done
  printf '%s' "$out"
}

personal_dir="${CLAUDE_PLUGIN_DATA:-}/conventions"
personal=$(list_md "$personal_dir")
project=$(list_md "${CLAUDE_PROJECT_DIR:-.}/.claude/conventions")

nearby=""
if [ -z "$project" ]; then
  start=$(cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null && pwd -P)
  for d in "$start"/*/ "$(dirname "$start")"/*/; do
    d="${d%/}"
    [ "$d" = "$start" ] && continue
    files=$(list_md "$d/.claude/conventions")
    [ -n "$files" ] && nearby="${nearby:+$nearby; }$(esc "$d")/.claude/conventions ($files)"
  done
fi

if [ -n "$project" ]; then
  catalog="\nProject catalog (.claude/conventions/): $project."
elif [ -n "$nearby" ]; then
  catalog="\nProject catalogs in nearby repos: $nearby. When working in one of these repos, its catalog is the project catalog."
else
  catalog="\nNo project catalog in this repo yet — the skill bootstraps one on the first approved save."
fi
[ -n "${CLAUDE_PLUGIN_DATA:-}" ] && catalog="$catalog\nPersonal catalog ($(esc "$personal_dir")): ${personal:-empty}."

ctx="<coding-conventions>\nThe coding-conventions plugin is installed. Invoke the \`coding-conventions:coding-conventions\` skill via the Skill tool BEFORE planning, designing, writing or reviewing code in this session, and whenever the user corrects or steers a code style/structure/test choice (offer to record it). Project conventions override personal ones.${catalog}\n</coding-conventions>"

printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' "$ctx"
