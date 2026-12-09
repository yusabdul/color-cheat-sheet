#!/usr/bin/env bash
# Install the color-cheat-sheet skill for one or more coding agents.
# Usage: scripts/install.sh <claude|codex|antigravity|grok|all> [--project [DIR]]
set -euo pipefail

SKILL="color-cheat-sheet"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$ROOT/skills/$SKILL"

usage() {
  cat <<'EOF'
Usage: scripts/install.sh <agent> [--project [DIR]]

Agents:  claude | codex | antigravity | grok | all

Without --project the skill goes into the agent's user-level folder.
With --project it goes into the project folder DIR (default: current directory).

Examples:
  scripts/install.sh all
  scripts/install.sh codex
  scripts/install.sh all --project ~/my-app
EOF
}

agent="${1:-}"
if [ -z "$agent" ] || [ "$agent" = "-h" ] || [ "$agent" = "--help" ]; then
  usage
  exit 0
fi
shift

scope="global"
proj="."
while [ $# -gt 0 ]; do
  case "$1" in
    --project)
      scope="project"
      if [ $# -gt 1 ] && [ "${2#--}" = "$2" ]; then
        proj="$2"
        shift
      fi
      ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 1 ;;
  esac
  shift
done

if [ ! -f "$SRC/SKILL.md" ]; then
  echo "Cannot find $SRC/SKILL.md" >&2
  exit 1
fi

dest_for() {
  case "$scope:$1" in
    global:claude)       echo "$HOME/.claude/skills" ;;
    global:codex)        echo "$HOME/.codex/skills" ;;
    global:antigravity)  echo "$HOME/.gemini/config/skills" ;;
    global:grok)         echo "$HOME/.grok/skills" ;;
    project:claude)      echo "$proj/.claude/skills" ;;
    project:codex|project:antigravity|project:grok) echo "$proj/.agents/skills" ;;
    *) return 1 ;;
  esac
}

case "$agent" in
  all) agents="claude codex antigravity grok" ;;
  claude|codex|antigravity|grok) agents="$agent" ;;
  *) echo "Unknown agent: $agent" >&2; usage >&2; exit 1 ;;
esac

done_list=""
for a in $agents; do
  dest="$(dest_for "$a")"
  case " $done_list " in *" $dest "*) continue ;; esac
  mkdir -p "$dest"
  rm -rf "${dest:?}/$SKILL"
  cp -R "$SRC" "$dest/$SKILL"
  echo "Installed for $a: $dest/$SKILL"
  done_list="$done_list $dest"
done

echo "Restart the agent so it picks up the new skill."
