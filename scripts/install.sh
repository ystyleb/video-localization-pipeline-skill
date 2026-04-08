#!/usr/bin/env bash
set -euo pipefail

MODE="symlink"
if [[ "${1:-}" == "--copy" ]]; then
  MODE="copy"
fi

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_NAME="video-localization-pipeline"
SOURCE_DIR="$REPO_ROOT/$SKILL_NAME"
TARGET_ROOT="${CODEX_HOME:-$HOME/.codex}/skills"
TARGET_DIR="$TARGET_ROOT/$SKILL_NAME"

mkdir -p "$TARGET_ROOT"
rm -rf "$TARGET_DIR"

if [[ "$MODE" == "copy" ]]; then
  cp -R "$SOURCE_DIR" "$TARGET_DIR"
  echo "Copied $SKILL_NAME to $TARGET_DIR"
else
  ln -s "$SOURCE_DIR" "$TARGET_DIR"
  echo "Symlinked $SKILL_NAME to $TARGET_DIR"
fi
