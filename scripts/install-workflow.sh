#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MODE=""
TARGET=""
REMOVE=0

usage() {
  cat <<'EOF'
Usage:
  install-workflow.sh --global [--remove]
  install-workflow.sh --project <path> [--remove]

Creates symlinks only. Existing files and unrelated links are never replaced.
EOF
}

while (($#)); do
  case "$1" in
    --global)
      MODE="global"
      shift
      ;;
    --project)
      MODE="project"
      TARGET="${2:-}"
      [[ -n "$TARGET" ]] || { echo "error: --project requires a path"; exit 2; }
      shift 2
      ;;
    --remove)
      REMOVE=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "error: unknown argument: $1"
      usage
      exit 2
      ;;
  esac
done

[[ -n "$MODE" ]] || { usage; exit 2; }

if [[ "$MODE" == "global" ]]; then
  CODEX_DIR="${CODEX_HOME:-$HOME/.codex}"
  AGENTS_DEST="$CODEX_DIR/AGENTS.md"
  SKILLS_DEST="$HOME/.agents/skills"
else
  TARGET="$(cd "$TARGET" && pwd)"
  AGENTS_DEST="$TARGET/AGENTS.md"
  SKILLS_DEST="$TARGET/.agents/skills"
fi

same_link() {
  [[ -L "$1" ]] && [[ "$(readlink "$1")" == "$2" ]]
}

link_one() {
  local source="$1" destination="$2"
  mkdir -p "$(dirname "$destination")"
  if same_link "$destination" "$source"; then
    echo "ok: already linked $destination"
  elif [[ -e "$destination" || -L "$destination" ]]; then
    echo "skip: existing destination preserved: $destination"
  else
    ln -s "$source" "$destination"
    echo "linked: $destination -> $source"
  fi
}

remove_one() {
  local source="$1" destination="$2"
  if same_link "$destination" "$source"; then
    unlink "$destination"
    echo "removed: $destination"
  elif [[ -e "$destination" || -L "$destination" ]]; then
    echo "skip: not a workflow-kit link: $destination"
  else
    echo "ok: absent $destination"
  fi
}

operate() {
  if ((REMOVE)); then remove_one "$1" "$2"; else link_one "$1" "$2"; fi
}

operate "$ROOT/AGENTS.md" "$AGENTS_DEST"
mkdir -p "$SKILLS_DEST"
for skill in "$ROOT"/.agents/skills/*; do
  [[ -d "$skill" ]] || continue
  operate "$skill" "$SKILLS_DEST/$(basename "$skill")"
done

if ((REMOVE)); then
  echo "done: removed $MODE workflow links"
else
  echo "done: installed $MODE workflow links"
fi
