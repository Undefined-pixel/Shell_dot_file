#!/usr/bin/env bash
# Kopiert die Configs aus dem Repo auf den Host.
#
#   ./to_host.sh       common/ + linux/ bzw. mac/ (je nach OS) nach $HOME kopieren
#   ./to_host.sh -n    nur anzeigen, was passieren würde (dry-run)
#
# Es wird nichts auf dem Host gelöscht, nur überschrieben bzw. ergänzt.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EXCLUDES=(--exclude-from "$REPO/.syncignore")
DRY=()
[[ "${1:-}" == -n ]] && DRY=(-n)

case "$(uname)" in
  Darwin) OS=mac ;;
  Linux)  OS=linux ;;
  *) echo "Unbekanntes OS: $(uname)" >&2; exit 1 ;;
esac

for layer in common "$OS"; do
  [[ -d "$REPO/$layer" ]] || continue
  echo "==> $layer/  ->  ~/"
  rsync -av ${DRY[@]+"${DRY[@]}"} "${EXCLUDES[@]}" "$REPO/$layer/" "$HOME/"
done
