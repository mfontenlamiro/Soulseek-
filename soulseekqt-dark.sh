#!/usr/bin/env bash
# ==== Lanza SoulseekQt en modo oscuro (macOS / Linux) ====
# Uso:  ./soulseekqt-dark.sh            (busca SoulseekQt automáticamente)
#       ./soulseekqt-dark.sh /ruta/a/SoulseekQt   (ruta explícita, p. ej. el AppImage)
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
QSS="$DIR/dark.qss"
EXE="${1:-}"

if [[ -z "$EXE" ]]; then
  for c in \
    "/Applications/SoulseekQt.app/Contents/MacOS/SoulseekQt" \
    "$HOME/Applications/SoulseekQt.app/Contents/MacOS/SoulseekQt" \
    "$DIR"/SoulseekQt*.AppImage \
    "$HOME"/Applications/SoulseekQt*.AppImage \
    "$HOME"/Downloads/SoulseekQt*.AppImage \
    "$(command -v SoulseekQt 2>/dev/null || true)"; do
    if [[ -n "$c" && -x "$c" ]]; then EXE="$c"; break; fi
  done
fi

if [[ -z "$EXE" || ! -x "$EXE" ]]; then
  echo "No encontré SoulseekQt. Pásame la ruta: $0 /ruta/a/SoulseekQt" >&2
  echo "(Si es un AppImage, primero: chmod +x SoulseekQt*.AppImage)" >&2
  exit 1
fi

exec "$EXE" -style fusion -stylesheet "$QSS" "${@:2}"
