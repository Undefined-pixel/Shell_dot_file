#!/usr/bin/env bash
# Kopiert die Configs vom Host ins Repo.
#
#   ./to_repo.sh                     alle getrackten Configs aktualisieren
#   ./to_repo.sh -n                  nur anzeigen, was passieren würde (dry-run)
#   ./to_repo.sh add <common|linux|mac> <pfad>
#                                    neue Config aufnehmen, z.B.
#                                    ./to_repo.sh add mac ~/.config/karabiner
#
# Was getrackt wird, bestimmt allein der Inhalt von common/, linux/ und mac/:
# jeder Eintrag direkt darin (z.B. .zshrc) und jeder Eintrag in deren .config/
# (z.B. .config/nvim). Verzeichnisse werden gespiegelt (--delete).
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EXCLUDES=(--exclude-from "$REPO/.syncignore")
DRY=()

case "$(uname)" in
  Darwin) OS=mac ;;
  Linux)  OS=linux ;;
  *) echo "Unbekanntes OS: $(uname)" >&2; exit 1 ;;
esac

# Gibt die getrackten Pfade (relativ zu $HOME) einer Ebene aus.
items() {
  local layer="$REPO/$1" e
  [[ -d "$layer" ]] || return 0
  for e in "$layer"/* "$layer"/.[!.]*; do
    [[ -e "$e" ]] || continue
    e="${e##*/}"
    [[ "$e" == .config ]] && continue
    echo "$e"
  done
  for e in "$layer"/.config/* "$layer"/.config/.[!.]*; do
    [[ -e "$e" ]] && echo ".config/${e##*/}"
  done
  return 0
}

sync_item() { # <layer> <rel-pfad>
  local src="$HOME/$2" dst="$REPO/$1/$2"
  if [[ ! -e "$src" ]]; then
    echo "!! fehlt auf dem Host: ~/$2" >&2
    return 0
  fi
  echo "==> ~/$2  ->  $1/$2"
  [[ ${#DRY[@]} -gt 0 ]] || mkdir -p "$(dirname "$dst")"
  if [[ -d "$src" ]]; then
    rsync -a --delete ${DRY[@]+"${DRY[@]}"} "${EXCLUDES[@]}" "$src/" "$dst/"
  else
    rsync -a ${DRY[@]+"${DRY[@]}"} "$src" "$dst"
  fi
}

if [[ "${1:-}" == -n ]]; then DRY=(-n -v); shift; fi

if [[ "${1:-}" == add ]]; then
  layer="${2:?Ebene fehlt: common, linux oder mac}"
  path="${3:?Pfad fehlt}"
  [[ "$layer" =~ ^(common|linux|mac)$ ]] || { echo "Ebene muss common, linux oder mac sein" >&2; exit 1; }
  abs="$(cd "$(dirname "$path")" && pwd)/$(basename "$path")"
  rel="${abs#"$HOME"/}"
  [[ "$rel" != "$abs" ]] || { echo "Pfad muss in \$HOME liegen" >&2; exit 1; }
  [[ "$rel" != */* || "$rel" == .config/* && "$rel" != .config/*/* ]] \
    || { echo "Nur Einträge direkt in ~ oder ~/.config werden unterstützt" >&2; exit 1; }
  sync_item "$layer" "$rel"
  exit 0
fi

for layer in common "$OS"; do
  while IFS= read -r rel; do
    sync_item "$layer" "$rel"
  done < <(items "$layer")
done
