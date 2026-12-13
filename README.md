# NvChad Configuration - Nabil

<p align="center">
  <img src="https://upload.wikimedia.org/wikipedia/commons/4/4f/Neovim-logo.svg" alt="Neovim" width="220">
</p>

<p align="center">
  An NvChad-based Neovim configuration built to make the editor feel fast, tidy, and ready for daily coding.
</p>

<p align="center">
  <a href="https://neovim.io/"><img alt="Neovim" src="https://img.shields.io/badge/Editor-Neovim-57A143?style=for-the-badge&logo=neovim&logoColor=white"></a>
  <a href="https://nvchad.com/"><img alt="NvChad" src="https://img.shields.io/badge/Framework-NvChad-00A3FF?style=for-the-badge&logo=neovim&logoColor=white"></a>
  <a href="https://www.lua.org/"><img alt="Lua" src="https://img.shields.io/badge/Config-Lua-2C2D72?style=for-the-badge&logo=lua&logoColor=white"></a>
  <a href="https://github.com/folke/lazy.nvim"><img alt="lazy.nvim" src="https://img.shields.io/badge/Plugin_Manager-lazy.nvim-7C3AED?style=for-the-badge&logo=lua&logoColor=white"></a>
  <a href="https://sw.kovidgoyal.net/kitty/"><img alt="Kitty Terminal" src="https://img.shields.io/badge/Terminal-Kitty-111111?style=for-the-badge&logo=gnometerminal&logoColor=white"></a>
  <a href="https://www.nerdfonts.com/"><img alt="Nerd Fonts" src="https://img.shields.io/badge/Icons-Nerd_Fonts-0F172A?style=for-the-badge&logo=fontawesome&logoColor=white"></a>
</p>

## Overview

This repo contains a custom configuration for Neovim + NvChad. It already includes configuration for the UI, LSP, formatters, snippets, file explorer, Treesitter, and a few extra plugins such as Triforce, Trouble, Todo Comments, Markview, Neocord, Floaterm, Timerly, and Typr.

This configuration suits you if you want Neovim to look like an IDE while staying lightweight and easy to customize.

## Key Features

- Base editor uses Neovim and NvChad.
- Plugins are managed automatically by `lazy.nvim`.
- `everblush` theme with a minimal statusline.
- `nvim-tree` file explorer that still shows dotfiles and files from `.gitignore`.
- LSP for HTML, CSS, C/C++, PHP, Python, Go, TypeScript/JavaScript, Rust, and Java.
- Automatic inlay hints when LSP is active.
- Formatting via `conform.nvim` for Lua, CSS, HTML, Python, C/C++, PHP, JavaScript, TypeScript, and Blade.
- Treesitter for syntax highlighting in several popular languages.
- Blade/PHP support, custom snippets, TODO comments, diagnostics list, floating terminal, and markdown preview.
- Ready to use alongside a modern terminal such as Kitty.

## Logo & Tech

| Technology | Role | Link |
| --- | --- | --- |
| Neovim | Main editor | [Website](https://neovim.io/) / [Download](https://github.com/neovim/neovim/releases/latest) |
| NvChad | Neovim configuration framework | [nvchad.com](https://nvchad.com/) |
| Lua | Configuration language | [lua.org](https://www.lua.org/) |
| lazy.nvim | Plugin manager | [folke/lazy.nvim](https://github.com/folke/lazy.nvim) |
| Kitty | Recommended terminal | [Download Kitty](https://sw.kovidgoyal.net/kitty/) |
| Nerd Fonts | Fonts so icons display properly | [Download Nerd Fonts](https://www.nerdfonts.com/) |

## Project Structure

```text
.
|-- init.lua                 # NvChad and lazy.nvim bootstrap
|-- lua/
|   |-- chadrc.lua           # Theme, UI, dashboard, highlights
|   |-- mappings.lua         # Custom keymaps
|   |-- options.lua          # Editor options
|   |-- autocmds.lua         # Custom autocommands
|   |-- configs/             # Plugin/LSP/formatter configuration
|   |-- plugins/             # Additional plugin list
|   `-- snippets/            # Custom snippets
|-- lazy-lock.json           # Locked plugin versions
`-- README.md
```

## Prerequisites

Before installing, make sure these tools are available:

- A modern version of [Neovim](https://github.com/neovim/neovim/releases/latest).
- [Git](https://git-scm.com/).
- A comfortable terminal, for example [Kitty](https://sw.kovidgoyal.net/kitty/).
- A [Nerd Font](https://www.nerdfonts.com/) so NvChad icons, the file explorer, and the statusline look tidy.
- Language tools as needed, for example `node`, `npm`, `python`, `go`, `rust`, `clangd`, `php`, or `composer`.

## How to Install

### Linux, macOS, or WSL

Back up any existing config:

```bash
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
mv ~/.local/share/nvim ~/.local/share/nvim.bak 2>/dev/null || true
mv ~/.local/state/nvim ~/.local/state/nvim.bak 2>/dev/null || true
mv ~/.cache/nvim ~/.cache/nvim.bak 2>/dev/null || true
```

Clone this repo:

```bash
git clone https://github.com/nabil-udah-kenyang/Nvchad-Configuration-.git ~/.config/nvim
```

Run Neovim:

```bash
nvim
```

On first launch, `lazy.nvim` downloads the plugins automatically. Wait for it to finish, then restart Neovim.

### Windows PowerShell

Back up any existing config:

```powershell
Rename-Item $env:LOCALAPPDATA\nvim nvim.bak -ErrorAction SilentlyContinue
Rename-Item $env:LOCALAPPDATA\nvim-data nvim-data.bak -ErrorAction SilentlyContinue
```

Clone this repo:

```powershell
git clone https://github.com/nabil-udah-kenyang/Nvchad-Configuration-.git $env:LOCALAPPDATA\nvim
```

Run:

```powershell
nvim
```

## One-liner

For Linux, macOS, or WSL:

```bash
git clone https://github.com/nabil-udah-kenyang/Nvchad-Configuration-.git ~/.config/nvim && nvim
```

## After Install

Run the health check:

```vim
:checkhealth
```

Check plugins:

```vim
:Lazy
```

Check active LSP:

```vim
:LspInfo
```

Format a file manually:

```vim
:lua require("conform").format()
```

## Configured LSPs

The LSP configuration lives in `lua/configs/lspconfig.lua`.

| Language | LSP |
| --- | --- |
| HTML | `html` |
| CSS | `cssls` |
| C/C++ | `clangd` |
| PHP | `intelephense` |
| Python | `pyright` |
| Go | `gopls` |
| JavaScript/TypeScript | `ts_ls`, `tsgo` |
| Rust | `rust_analyzer` |
| Java | `jdtls` |

If one of the LSPs is not active, install the matching server through Mason or your language's package manager.

## Formatters

Formatters are configured in `lua/configs/conform.lua`.

| Filetype | Formatter |
| --- | --- |
| Lua | `stylua` |
| CSS/HTML | `prettier` |
| Python | `black` |
| C/C++ | `clang-format` |
| PHP | `pint` |
| JavaScript/TypeScript | `prettierd` |
| Blade | `blade-formatter` |

## Customization

- Change the theme and appearance in `lua/chadrc.lua`.
- Add or change keymaps in `lua/mappings.lua`.
- Set editor behavior in `lua/options.lua`.
- Add new plugins in the `lua/plugins/` folder.
- Add custom snippets in the `lua/snippets/` folder.

## Troubleshooting

If icons do not appear, make sure the terminal uses a Nerd Font.

If plugins fail to install, open:

```vim
:Lazy
```

Then try `sync` from the Lazy menu.

If LSP is not working, check:

```vim
:checkhealth lsp
:LspInfo
```

If the formatter is not working, make sure the formatter binary is installed and can be called from the terminal.

# Neovim Cheatsheet

> Use `/word` in Neovim to quickly find a shortcut.  
> Notation: `Ctrl` = Control key, `Space` = spacebar, `Shift` = Shift key.

---

## Normal Mode — Navigation

| Shortcut | Function |
| --- | --- |
| `w` | To the start of the next word |
| `b` | To the start of the previous word |
| `e` | To the end of the next word |
| `0` | To the start of the line |
| `^` | To the first non-space character in the line |
| `$` | To the end of the line |
| `gg` | To the top line |
| `G` | To the bottom line |
| `{number}gg` | To a specific line, e.g. `20gg` |
| `Ctrl-d` | Scroll down half a screen |
| `Ctrl-u` | Scroll up half a screen |
| `zt` | Put the active line at the top of the screen |
| `zz` | Put the active line in the middle of the screen |
| `zb` | Put the active line at the bottom of the screen |

## Normal Mode — Entering Other Modes

| Shortcut | Function |
| --- | --- |
| `i` | Insert before the cursor |
| `I` | Insert at the start of the line's text |
| `a` | Insert after the cursor |
| `A` | Insert at the end of the line |
| `o` | Create a new line below and insert |
| `O` | Create a new line above and insert |
| `v` | Enter Visual mode |
| `:` | Enter Command-line mode |

## Normal Mode — Edit, Copy, & Delete

| Shortcut | Function |
| --- | --- |
| `x` | Delete the character under the cursor |
| `p` | Paste after the cursor |
| `u` | Undo |
| `Ctrl-r` | Redo |
| `yy` | Copy one line |
| `{number}yy` | Copy a number of lines, e.g. `3yy` |
| `dd` | Delete one line |
| `{number}dd` | Delete a number of lines, e.g. `3dd` |
| `cc` | Delete the line contents and enter Insert mode |
| `{number}cc` | Delete a number of lines and enter Insert mode |
| `S` | Delete the line contents and enter Insert mode |
| `ciw` | Change one word: delete then enter Insert mode |
| `diw` | Delete one word |
| `yiw` | Copy one word |
| `.` | Repeat the last editing command |

---

## Visual Mode — Basics

| Shortcut | Function |
| --- | --- |
| `Esc` | Back to Normal mode |
| `y` | Copy the selection |
| `d` | Delete / cut the selection |
| `v` | Start a character-wise selection |
| `V` | Select one full line |
| `v` → `b` → `e` | Select one word from end to start |

## Visual Mode — Selecting Objects

> Start with `v`, then type the following combos.

| Shortcut | Function |
| --- | --- |
| `vit` | Select the contents inside an HTML / Blade tag |
| `vat` | Select the tag along with its contents |
| `vi(` or `vib` | Select the contents inside `()` |
| `va(` or `vab` | Select `()` along with its contents |
| `va{` or `vaB` | Select `{}` along with its contents |

---

## Window & Buffer

| Shortcut | Function |
| --- | --- |
| `Ctrl-w` + `←/↓/↑/→` | Move to the window in that direction |
| `Ctrl-w` then `v` | Split the window vertically |
| `Space` + `x` | Close the buffer *(custom keymap)* |

## Custom Keymaps / Plugins

| Shortcut | Function |
| --- | --- |
| `Ctrl-j` | Multi-cursor mode |
| `Ctrl-p` | Open the floating terminal |
| `Ctrl-h` | Move to the terminal panel on the left |
| `Ctrl-l` | Move to the terminal panel on the right |

---

## Patterns Worth Remembering

```text
[number] + command  → repeat the command several times
c                    → change: delete then go straight to Insert mode
d                    → delete: delete without entering Insert mode
y                    → yank: copy
i                    → inside / within an object
a                    → around / the object plus its surrounding wrapper
```

Quick examples: `ciw` = change word, `diw` = delete word, `yiw` = copy word.


## License

This project follows the license in the [LICENSE](./LICENSE) file. Feel free to use, fork, and modify it as needed.
