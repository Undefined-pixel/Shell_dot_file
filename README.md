<div align="center">

# 🐚 Dotfiles

**Personal configs for Linux and macOS**

![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![macOS](https://img.shields.io/badge/macOS-000000?style=for-the-badge&logo=apple&logoColor=white)
![Zsh](https://img.shields.io/badge/Zsh-4EAA25?style=for-the-badge&logo=zsh&logoColor=white)
![Neovim](https://img.shields.io/badge/Neovim-57A143?style=for-the-badge&logo=neovim&logoColor=white)


[Quick start](#-quick-start) · [What's inside](#-whats-inside) · [Structure](#-structure) · [Syncing](#-syncing)

</div>

## 🚀 Quick start

```sh
git clone <repo> ~/repo/Shell_dot_file && cd ~/repo/Shell_dot_file
./to_host.sh -n          # preview what would change
./to_host.sh             # copy the configs to $HOME
chsh -s "$(which zsh)"   # make zsh the default shell
```

> [!WARNING]
> `to_host.sh` overwrites existing configs in `$HOME`. Run it with `-n` first.

## 📦 What's inside

| | Linux | macOS |
|---|---|---|
| **Window manager** | i3, Sway | AeroSpace |
| **Bar** | i3blocks, Waybar | SketchyBar |
| **Launcher** | Rofi | – |
| **Window borders** | – | borders |
| **Shell** | Zsh | Zsh |
| **Terminal** | Kitty, WezTerm | Kitty, WezTerm |
| **Multiplexer** | tmux | tmux |
| **Editor** | [Neovim](common/.config/nvim/README.md), Vim, Zed | [Neovim](common/.config/nvim/README.md), Vim, Zed |
| **System info** | fastfetch | fastfetch |

📖 New to the Neovim setup? See the [Python guide](common/.config/nvim/scripts/python-anleitung.md).

## 🗂 Structure

Each folder mirrors `$HOME`, so `common/.config/nvim` ends up in `~/.config/nvim`.

```text
Shell_dot_file/
├── common/       # Linux and macOS
├── linux/        # Linux only
├── mac/          # macOS only
├── extras/       # not copied automatically (wallpaper, gitconfig template)
├── to_host.sh    # repo → host
├── to_repo.sh    # host → repo
└── .syncignore   # files that are never copied
```

## 🔄 Syncing

| Command | Direction | What it does |
|---|---|---|
| `./to_host.sh` | repo → host | copies `common/` plus `linux/` or `mac/`, depending on the OS |
| `./to_repo.sh` | host → repo | updates all configs that are already in the repo |
| `./to_repo.sh add mac ~/.config/karabiner` | host → repo | adds a new config (`common`, `linux` or `mac`) |

Add `-n` right after the script name for a dry run, e.g. `./to_repo.sh -n`.

> [!IMPORTANT]
> `to_repo.sh` mirrors directories: files that are missing on the host are **also deleted from the repo**.
> `to_host.sh` never deletes anything on the host, it only overwrites.
