#!/usr/bin/env sh
set -eu

SKILL="${1:-all}"
TARGET_ROOT="${2:-}"
REPO="${TRIXMORE_SKILL_REPO:-https://github.com/maliang/trixmore-skill}"
REF="${TRIXMORE_SKILL_REF:-main}"
TMP_ROOT="${TMPDIR:-/tmp}/trixmore-skill-$$"
ZIP_PATH="$TMP_ROOT/source.zip"
EXTRACT_PATH="$TMP_ROOT/source"

cleanup() {
  rm -rf "$TMP_ROOT"
}
trap cleanup EXIT INT TERM

mkdir -p "$EXTRACT_PATH"
ARCHIVE_URL="$REPO/archive/refs/heads/$REF.zip"

if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$ARCHIVE_URL" -o "$ZIP_PATH"
elif command -v wget >/dev/null 2>&1; then
  wget -q "$ARCHIVE_URL" -O "$ZIP_PATH"
else
  echo "curl or wget is required to download $ARCHIVE_URL" >&2
  exit 1
fi

if ! command -v unzip >/dev/null 2>&1; then
  echo "unzip is required to extract $ZIP_PATH" >&2
  exit 1
fi

unzip -q "$ZIP_PATH" -d "$EXTRACT_PATH"
REPO_ROOT=$(find "$EXTRACT_PATH" -mindepth 1 -maxdepth 1 -type d | head -n 1)

if [ -z "$REPO_ROOT" ] || [ ! -f "$REPO_ROOT/scripts/install-codex.sh" ]; then
  echo "Unable to locate installer in downloaded archive." >&2
  exit 1
fi

sh "$REPO_ROOT/scripts/install-codex.sh" "$SKILL" "$TARGET_ROOT"
