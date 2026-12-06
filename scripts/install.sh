#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:---dry-run}"

case "$MODE" in
--dry-run | --apply) ;;
*)
  echo "Usage: $0 [--dry-run|--apply]"; exit 1
  ;;
esac

if [[ "$(uname -s)" != Darwin || "$(uname -m)" != arm64 ]]; then
  echo "This release targets Apple Silicon macOS."
  exit 1
fi

if [[ "$MODE" == "--apply" ]]; then
  BACKUP="$(mktemp -d "$HOME/.mac-dotfiles-backup.XXXXXXXX")"
  chmod 700 "$BACKUP"
  echo "Backup directory: $BACKUP"
fi

for component in aerospace sketchybar borders; do
  src="$ROOT/.config/$component"
  dst="$HOME/.config/$component"

  if [[ ! -d "$src" ]]; then
    echo "Missing source: $src"
    exit 1
  fi

  if [[ -L "$dst" ]]; then
    echo "Refusing to overwrite symlink: $dst"
    exit 1
  fi

  echo "$src -> $dst"

  if [[ "$MODE" == "--apply" ]]; then
    if [[ -e "$dst" ]]; then
      cp -RP "$dst" "$BACKUP/"
    fi

    mkdir -p "$dst"
    cp -RP "$src/." "$dst/"
  fi
done

if [[ "$MODE" == "--apply" ]]; then
  echo "Configuration copied."
  echo "Review the backup before reloading services."
else
  echo "Dry run complete. No files changed."
fi
