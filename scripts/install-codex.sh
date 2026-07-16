#!/usr/bin/env sh
set -eu

SKILL="${1:-all}"
TARGET_ROOT="${2:-}"
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SKILLS_ROOT=$(dirname "$SCRIPT_DIR")
AVAILABLE="lartrix thinkrix trix vschema-ui"

if [ -z "$TARGET_ROOT" ]; then
  if [ -n "${CODEX_HOME:-}" ]; then
    TARGET_ROOT="$CODEX_HOME/skills"
  else
    TARGET_ROOT="$HOME/.codex/skills"
  fi
fi

install_one() {
  name="$1"
  case " $AVAILABLE " in
    *" $name "*) ;;
    *) echo "Unknown skill '$name'. Available: $AVAILABLE" >&2; exit 1 ;;
  esac

  source_dir="$SKILLS_ROOT/$name"
  target_dir="$TARGET_ROOT/$name"
  mkdir -p "$target_dir"
  cp -R "$source_dir"/. "$target_dir"/
  echo "Installed $name -> $target_dir"
}

mkdir -p "$TARGET_ROOT"

if [ "$SKILL" = "all" ]; then
  for name in $AVAILABLE; do
    install_one "$name"
  done
else
  install_one "$SKILL"
fi
