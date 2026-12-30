# Dotfiles

Persönliche Configs für Linux und macOS.

## Aufbau

Jeder Ordner bildet `$HOME` ab:

| Ordner    | Wird verwendet auf | Inhalt |
|-----------|--------------------|--------|
| `common/` | Linux **und** Mac  | `.zshrc`, `.vimrc`, `.tmux.conf`, `.config/{nvim,kitty,wezterm,tmux,fastfetch,zed}`, `.config/.myshellconfig.sh` |
| `linux/`  | nur Linux          | `.config/{i3,sway,waybar,rofi}` |
| `mac/`    | nur macOS          | `.aerospace.toml`, `.config/{sketchybar,borders}` |
| `extras/` | –                  | Dinge, die nicht automatisch kopiert werden (Wallpaper, gitconfig-Vorlage) |

`common/.config/nvim` landet also z.B. in `~/.config/nvim`.

## Skripte

```sh
./to_host.sh          # Repo -> Host   (common/ + linux/ oder mac/, je nach OS)
./to_repo.sh          # Host -> Repo   (alle Configs, die schon im Repo liegen)
./to_repo.sh add mac ~/.config/karabiner   # neue Config aufnehmen (common|linux|mac)
```

Beide Skripte verstehen `-n` für einen Dry-Run (`./to_host.sh -n`).

- `to_repo.sh` spiegelt Verzeichnisse (Dateien, die auf dem Host fehlen, werden auch im Repo gelöscht).
- `to_host.sh` löscht nie etwas auf dem Host, es überschreibt nur.
- Was nie kopiert wird, steht in `.syncignore`.

## Neuer Rechner

```sh
git clone <repo> ~/repo/Shell_dot_file && cd ~/repo/Shell_dot_file
./to_host.sh
chsh -s "$(which zsh)"
```
