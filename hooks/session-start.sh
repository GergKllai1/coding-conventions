#!/usr/bin/env bash
# SessionStart: put a short always-on pointer in context so the skill gets invoked
# before code work instead of relying on description-based auto-loading.
set -u

list_md() {
  local dir="$1" out=""
  [ -d "$dir" ] || return 0
  for f in "$dir"/*.md; do
    [ -e "$f" ] || continue
    out="${out:+$out, }$(basename "$f")"
  done
  printf '%s' "$out"
}

personal=$(list_md "${CLAUDE_PLUGIN_DATA:-}/conventions")
project=$(list_md "${CLAUDE_PROJECT_DIR:-.}/.claude/conventions")

catalog=""
[ -n "$project" ] && catalog="$catalog\nProject catalog (.claude/conventions/): $project."
[ -n "$personal" ] && catalog="$catalog\nPersonal catalog: $personal."
[ -z "$catalog" ] && catalog="\nNo catalog in this repo yet — the skill bootstraps one on first save."

ctx="<coding-conventions>\nThe coding-conventions plugin is installed. Invoke the \`coding-conventions:coding-conventions\` skill via the Skill tool BEFORE planning, designing, writing or reviewing code in this session, and whenever the user corrects or steers a code style/structure/test choice (offer to record it). Project conventions override personal ones.${catalog}\n</coding-conventions>"

# Escape for JSON (only \ and " can appear in filenames; newlines are already literal \n).
ctx="${ctx//\\\\/\\\\\\\\}"
ctx="${ctx//\"/\\\"}"

printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' "$ctx"
exit 0
