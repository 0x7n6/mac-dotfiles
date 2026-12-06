#!/bin/bash
set -uo pipefail

export PATH="/opt/homebrew/bin:/usr/bin:/bin:$PATH"

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FAILED=0

echo "mac-dotfiles :: Environment Doctor"
echo "=================================="

sw_vers
uname -m

echo
echo "Dependencies:"

for tool in brew aerospace sketchybar borders macmon jq; do
  if command -v "$tool" >/dev/null 2>&1; then
    echo "[OK] $tool"
  else
    echo "[FAIL] $tool"
    FAILED=1
  fi
done

echo
echo "Shell configuration syntax:"

for file in \
  "$ROOT/scripts/install.sh" \
  "$ROOT/scripts/doctor.sh" \
  "$ROOT/.config/borders/bordersrc" \
  "$ROOT/.config/sketchybar/sketchybarrc" \
  "$ROOT"/.config/sketchybar/plugins/*.sh
do
  if bash -n "$file"; then
    echo "[OK] $(basename "$file")"
  else
    echo "[FAIL] $file"
    FAILED=1
  fi
done

echo
echo "Active AeroSpace configuration:"

if command -v aerospace >/dev/null 2>&1; then
  if aerospace reload-config --dry-run --no-gui; then
    echo "[OK] AeroSpace"
  else
    echo "[FAIL] AeroSpace"
    FAILED=1
  fi
fi

echo
echo "Background services:"

brew services list | grep -E 'sketchybar|borders' || true

echo
echo "Optional academic integration:"

for tool in nvim latexmk xelatex biber; do
  command -v "$tool" || echo "[OPTIONAL] Missing $tool"
done

exit "$FAILED"
