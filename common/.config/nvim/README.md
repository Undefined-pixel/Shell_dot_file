# Neovim Config

LazyVim-based config with support for Python, C++, JavaScript/TypeScript, Java and Rust.

## Requirements

```bash
# Clipboard support (already installed)
sudo pacman -S xclip

# Mason needs the following tools for the respective languages:
# Python: pip
# C++: cmake, gcc/clang
# JavaScript: npm/node
# Java: JDK 17+
# Rust: rustup/cargo
```

On first start, Mason automatically installs all LSPs, formatters and DAP adapters.

## Debugger Keybindings (DAP)

| Key | Action |
|---|---|
| `<leader>db` | Toggle breakpoint |
| `<leader>dB` | Conditional breakpoint |
| `<leader>dc` | Continue / start debugging |
| `<leader>dC` | Run to Cursor |
| `<leader>di` | Step Into |
| `<leader>do` | Step Over |
| `<leader>dO` | Step Out |
| `<leader>dp` | Pause |
| `<leader>dr` | Toggle REPL |
| `<leader>ds` | Start session |
| `<leader>dt` | Stop debugging (Terminate) |
| `<leader>dw` | Show widgets (Hover) |

## Debugger by Language

### Python (debugpy)

Mason installs `debugpy` automatically. Just set a breakpoint and press `<leader>dc`.

```
1. Open a .py file
2. <leader>db  -> Set breakpoint
3. <leader>dc  -> Start debugging (choose "Launch file")
```

### C++ (codelldb)

Mason installs `codelldb` automatically. The project must be compiled with debug symbols:

```bash
# Compile with debug symbols
g++ -g -o main main.cpp
# or with CMake
cmake -DCMAKE_BUILD_TYPE=Debug ..
```

```
1. Compile with the -g flag
2. Open the .cpp file
3. <leader>db  -> Set breakpoint
4. <leader>dc  -> Start debugging
5. Enter the path to the compiled binary when asked
```

### JavaScript / TypeScript (js-debug-adapter)

Mason installs `js-debug-adapter` automatically.

```
1. Open a .js/.ts file
2. <leader>db  -> Set breakpoint
3. <leader>dc  -> Start debugging
4. Choose "Launch file" (Node.js) or "Launch Chrome" (browser)
```

### Java (java-debug-adapter + java-test)

Mason installs `java-debug-adapter` and `java-test` automatically via jdtls.

```
1. Open a Java project (with pom.xml or build.gradle)
2. Wait until jdtls has fully loaded (may take a while the first time)
3. <leader>db  -> Set breakpoint
4. <leader>dc  -> Start debugging
```

Important: Java needs JDK 17+ for jdtls.

### Rust (codelldb)

Shares `codelldb` with C++. Mason installs it automatically.

```bash
# Compile in debug mode (default for cargo build)
cargo build
```

```
1. Open a .rs file in a Cargo project
2. <leader>db  -> Set breakpoint
3. <leader>dc  -> Start debugging
4. Choose the binary or use "cargo test" to debug tests
```

## Clipboard / Yank

`y` automatically copies to the system clipboard (via `unnamedplus`).
This means `yy` (copy line) or `y` in visual mode copies directly,
and you can paste with Ctrl+V in the browser.

Requirement: `xclip` must be installed (`sudo pacman -S xclip`).
