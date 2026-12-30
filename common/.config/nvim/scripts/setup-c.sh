#!/usr/bin/env bash
# Richtet C/C++-Unterstützung für LazyVim ein.
#   - Compiler (clang, make) über die Xcode Command Line Tools
#   - cmake über Homebrew
#   - clangd (LSP), codelldb (Debugger), clang-format über Mason
set -euo pipefail

command -v brew >/dev/null || { echo "Homebrew fehlt: https://brew.sh" >&2; exit 1; }
command -v nvim >/dev/null || { echo "Neovim (nvim) nicht gefunden." >&2; exit 1; }

echo "==> Prüfe Xcode Command Line Tools (clang, make)"
if xcode-select -p >/dev/null 2>&1; then
  echo "    vorhanden: $(xcode-select -p)"
else
  echo "    nicht gefunden, starte Installation. Bestätige den Dialog und starte das Script danach erneut."
  xcode-select --install
  exit 1
fi

echo "==> Installiere cmake via Homebrew"
brew install cmake

echo "==> Installiere clangd, codelldb und clang-format via Mason (kann etwas dauern)"
# Mason ist in LazyVim lazy-geladen, daher erst laden; MasonInstall läuft headless synchron.
nvim --headless \
  -c "Lazy! load mason.nvim" \
  -c "MasonInstall clangd codelldb clang-format" \
  -c "qall"

echo "==> Stelle sicher, dass die Treesitter-Parser für C/C++ da sind"
nvim --headless -c "TSInstallSync! c cpp" -c "qall" || echo "    (Treesitter-Schritt übersprungen)"

echo
echo "==> Fertig. Versionen:"
clang --version | head -1
make --version | head -1
cmake --version | head -1
echo
echo "Installierte Mason-Pakete:"
ls "$HOME/.local/share/nvim/mason/packages"
echo
echo "Öffne jetzt eine .c-Datei in nvim und prüfe mit :LspInfo, ob clangd läuft."
