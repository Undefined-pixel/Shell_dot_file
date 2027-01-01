# Python development with this Neovim config

This config is based on **LazyVim** with the Python extra enabled. It comes with `pyright` (language server), `ruff` (linter), `black` (formatter) and `debugpy` (debugger), plus neotest with the pytest adapter.

> `<leader>` is the **space bar**. Press it and wait a moment, and which-key shows you all available key combinations.

---

## 1. Create a project

```bash
mkdir ~/projects/myproject && cd ~/projects/myproject
python3 -m venv .venv          # create a virtual environment
source .venv/bin/activate
pip install requests pytest    # packages as needed
nvim .
```

**Important:** Create a separate `.venv` for each project. Only then can pyright find the installed packages, and you won't get false `Import could not be resolved` errors.

## 2. Select the venv in Neovim

| Key | Action |
|---|---|
| `<leader>cv` | select virtual environment (venv-selector, requires `fd`) |

Select `.venv/bin/python` here. Your choice is saved and loaded automatically the next time you open the project. If you start Neovim from a terminal with an activated venv, it is usually detected automatically.

## 3. Find files and navigate

| Key | Action |
|---|---|
| `<leader><leader>` or `<leader>ff` | find file |
| `<leader>/` | search text in the whole project (grep) |
| `<leader>e` | toggle file tree |
| `<S-h>` / `<S-l>` | previous / next buffer (tab) |
| `<leader>bd` | close buffer |
| `<C-h/j/k/l>` | switch between windows |

## 4. Code intelligence (LSP: pyright + ruff)

| Key | Action |
|---|---|
| `gd` | go to definition |
| `gr` | show all references |
| `K` | documentation and type under the cursor |
| `gK` | signature help (function parameters) |
| `<leader>ca` | code actions (e.g. add import, fix error) |
| `<leader>co` | sort and clean up imports (ruff) |
| `<leader>cr` | rename symbol (across the whole project) |
| `<leader>ss` | symbols in the file (functions, classes) |
| `<C-o>` | jump back to the previous position |

**Autocompletion** (blink.cmp) opens by itself as you type:
- `<C-n>` / `<C-p>`: next / previous suggestion
- `<CR>` (Enter): accept suggestion
- `<C-Space>`: open suggestions manually

## 5. Errors and warnings

| Key | Action |
|---|---|
| `]d` / `[d` | next / previous diagnostic |
| `]e` / `[e` | next / previous error |
| `<leader>cd` | show diagnostics for the current line in a popup |
| `<leader>xx` | list all problems (Trouble) |

## 6. Formatting

**black** formats the file automatically **on save** (`:w`).

| Key | Action |
|---|---|
| `<leader>cf` | format now |
| `<leader>uf` | toggle auto-format (global) |
| `<leader>uF` | toggle auto-format (this buffer only) |

## 7. Run code

| Key / command | Action |
|---|---|
| `<C-/>` | open/close the terminal at the bottom, then run e.g. `python main.py` |
| `:!.venv/bin/python %` | run the current file with the venv Python (`%` = current file) |
| `:!python3 %` | run the current file with the system Python |

In the terminal, press `<Esc><Esc>` to enter normal mode so you can scroll or copy.

## 8. Debugging (nvim-dap + debugpy)

| Key | Action |
|---|---|
| `<leader>db` | toggle breakpoint |
| `<leader>dB` | conditional breakpoint |
| `<leader>dc` | start debugger / continue |
| `<leader>di` | step into the function |
| `<leader>dO` | step over the line |
| `<leader>do` | step out of the function |
| `<leader>du` | toggle debug UI |
| `<leader>de` | evaluate expression (also in visual mode) |
| `<leader>dt` | terminate debugger |
| `<leader>dPt` | debug test method |
| `<leader>dPc` | debug test class |

When you press `<leader>dc`, the debugger asks for a configuration. For a normal script, choose **"file"**. The config sets `justMyCode = false`, so you can also step into library code.

## 9. Tests (neotest + pytest)

Test files are named `test_*.py`, test functions `test_*`.

| Key | Action |
|---|---|
| `<leader>tr` | run test under the cursor |
| `<leader>tt` | run all tests in the file |
| `<leader>tT` | run all tests in the project |
| `<leader>tl` | rerun the last test |
| `<leader>ts` | toggle test summary |
| `<leader>to` | show test output |
| `<leader>td` | debug test under the cursor |

## 10. Fast editing

| Key | Action |
|---|---|
| `gcc` | comment or uncomment line (`gc` in visual mode) |
| `s` | jump to any position (flash) |
| `vaf` / `vif` | select whole function / function body |
| `vac` / `vic` | select whole class / class body |
| `]f` / `[f` | next / previous function |
| `<A-j>` / `<A-k>` | move line down / up |
| `<leader>sr` | search and replace in the project (grug-far) |

## 11. When something doesn't work

| Command | Purpose |
|---|---|
| `:LspInfo` | Is pyright or ruff running for this file? |
| `:Mason` | install or update tools |
| `:Lazy` | manage or update plugins |
| `:checkhealth` | general diagnostics |
| `:ConformInfo` | Which formatter is being used? |

**Common problems:**
- **Imports are marked red:** No venv is selected. Select it with `<leader>cv` and restart the language server with `:LspRestart` if needed.
- **Debugger doesn't start:** Check in `:Mason` whether `debugpy` is installed.
- **Tests aren't found:** `pytest` must be installed in the selected venv.
- **New machine:** `scripts/setup-python.sh` installs everything. With `--basedpyright` it works without Node. For `<leader>cv`, also run `brew install fd`.

---

## Typical workflow

1. `cd myproject && source .venv/bin/activate && nvim .`
2. Open a file with `<leader><leader>`
3. Write code, look things up with `K` and `gd`, fix errors with `<leader>ca`
4. Save with `:w`; black formats the file automatically
5. Open the terminal with `<C-/>` and run `python main.py`
6. Run the tests with `<leader>tt`
7. For bugs: set a breakpoint with `<leader>db`, then press `<leader>dc` and choose "file"
