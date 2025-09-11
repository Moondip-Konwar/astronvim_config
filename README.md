# AstroNvim User Config Template (v5+)

A ready-to-use **AstroNvim user configuration** for web dev (Nuxt, Vue, Python, TS/JS).

This guide works for **Linux** and **Windows** (WSL or native). Just follow commands step by step.

---

## 🛠️ 1. Backup existing Neovim

### Linux

```bash
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak
```

### Windows (PowerShell)

```powershell
Rename-Item $env:LOCALAPPDATA\nvim $env:LOCALAPPDATA\nvim.bak
Rename-Item $env:LOCALAPPDATA\nvim-data $env:LOCALAPPDATA\nvim-data.bak
Rename-Item $env:LOCALAPPDATA\nvim-state $env:LOCALAPPDATA\nvim-state.bak
```

---

## 🛠️ 2. Install Neovim

### Linux (Debian/Ubuntu/Mint)

```bash
sudo apt update
sudo apt install neovim git curl -y
```

### Windows

- Download **Neovim installer**: [https://github.com/neovim/neovim/releases](https://github.com/neovim/neovim/releases)
- Install Git: [https://git-scm.com/download/win](https://git-scm.com/download/win)

---

## 🛠️ 3. Clone your AstroNvim user config

```bash
git clone --depth 1 git@github.com:Moondip-Konwar/astronvim_config.git ~/.config/nvim  # Linux
```

```powershell
git clone --depth 1 git@github.com:Moondip-Konwar/astronvim_config.git $env:LOCALAPPDATA\nvim  # Windows
```

> This is your **user config fork**; AstroNvim core will remain separate.

---

## 🛠️ 4. Start Neovim

```bash
nvim
```

- On first launch, AstroNvim will **bootstrap itself**: install plugins, Treesitter, and LSP dependencies.
- Wait for “Working” screen to finish.

---

## 🛠️ 5. Install Mason LSPs / Formatters

Inside Neovim:

```vim
:MasonInstall lua-language-server typescript-language-server volar html-css-id-language-server css-lsp pyright prettier eslint
```

- **Lua** → for Neovim config
- **TS/JS + Vue/Nuxt** → Volar + TS server
- **HTML/CSS** → Syntax + LSP
- **Python** → Pyright
- **Formatters** → Prettier + ESLint

---

## 🛠️ 6. Verify LSP is running

```vim
:LspInfo
```

- Shows which LSPs are active in the current buffer.
- Open a `.py` file → Pyright should attach automatically.
- Open a `.vue` or `.ts` file → Volar + TS server attaches automatically.

---

## 🛠️ 7. Optional: Autoformat on save

Add to `~/.config/nvim/lua/user/init.lua`:

```lua
vim.cmd([[autocmd BufWritePre * lua vim.lsp.buf.format()]])
```

- Automatically formats on save for all languages with configured LSP/formatters.

---

## 🛠️ 8. Basic Keybindings

| Action            | Shortcut          |
| ----------------- | ----------------- |
| Fuzzy file search | `<leader>ff`      |
| Live grep         | `<leader>fg`      |
| File explorer     | `<leader>e`       |
| Git status        | `<leader>gs`      |
| Toggle terminal   | `<leader>t`       |
| Hover docs        | `K`               |
| Undo              | `u`               |
| Redo              | `<C-r>`           |
| Copy / Yank       | `y` (Visual mode) |
| Paste             | `p` (Normal mode) |

> `<leader>` defaults to `space`.
