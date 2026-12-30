#!/usr/bin/env bash
# Richtet Python-Unterstützung für LazyVim ein.
#
# Nutzung:
#   ./setup-python.sh                 # Node + Python via brew, dann pyright/black/debugpy via Mason
#   ./setup-python.sh --basedpyright  # ohne Node: basedpyright statt pyright
set -euo pipefail

OPTIONS_FILE="$HOME/.config/nvim/lua/config/options.lua"
LSP_LINE='vim.g.lazyvim_python_lsp = "basedpyright"'

USE_BASED=false
if [[ "${1:-}" == "--basedpyright" ]]; then
  USE_BASED=true
elif [[ -n "${1:-}" ]]; then
  echo "Unbekannte Option: $1" >&2
  echo "Nutzung: $0 [--basedpyright]" >&2
  exit 1
fi

command -v brew >/dev/null || { echo "Homebrew fehlt: https://brew.sh" >&2; exit 1; }
command -v nvim >/dev/null || { echo "Neovim (nvim) nicht gefunden." >&2; exit 1; }

if $USE_BASED; then
  echo "==> Installiere Python via Homebrew"
  brew install python
  LSP_PKG="basedpyright"

  if grep -qF "lazyvim_python_lsp" "$OPTIONS_FILE"; then
    echo "==> lazyvim_python_lsp ist schon in options.lua gesetzt, ändere nichts"
  else
    echo "==> Trage basedpyright in $OPTIONS_FILE ein"
    printf '\n-- Python-LSP: basedpyright (braucht kein Node)\n%s\n' "$LSP_LINE" >> "$OPTIONS_FILE"
  fi
else
  echo "==> Installiere Node und Python via Homebrew"
  brew install node python
  LSP_PKG="pyright"
fi

echo "==> Installiere $LSP_PKG, black und debugpy via Mason (kann etwas dauern)"
# Mason ist in LazyVim lazy-geladen, daher erst laden; MasonInstall läuft headless synchron.
nvim --headless \
  -c "Lazy! load mason.nvim" \
  -c "MasonInstall $LSP_PKG black debugpy" \
  -c "qall"

echo
echo "==> Fertig. Installierte Mason-Pakete:"
ls "$HOME/.local/share/nvim/mason/packages"
echo
echo "Öffne jetzt eine .py-Datei in nvim und prüfe mit :LspInfo, ob $LSP_PKG läuft."
