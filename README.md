# dotfiles

A curated, cohesive development environment — tailored by AI (Claude) for productivity and clarity.

## What's inside

| Category | Tool | Purpose |
|---|---|---|
| Shell | [zsh](https://www.zsh.org/) + [Oh-My-Zsh](https://ohmyz.sh/) | Primary shell with autosuggestions, syntax highlighting, completions |
| Prompt | [Starship](https://starship.rs/) | Fast, informative cross-shell prompt |
| Terminal | [WezTerm](https://wezfurlong.org/wezterm/) | GPU-accelerated terminal with Lua config |
| Multiplexer | [Zellij](https://zellij.dev/) | Terminal multiplexer with tabs and panes |
| Editor | [Neovim](https://neovim.io/) | Full IDE experience with LSP, completion, fuzzy finding |
| Git UI | [lazygit](https://github.com/jesseduffield/lazygit) | Terminal UI for git |
| File manager | [yazi](https://github.com/sxyazi/yazi) | Blazing-fast terminal file manager with previews |
| Fuzzy finder | [fzf](https://github.com/junegunn/fzf) | Fuzzy search for files, history, and more |
| Search | [ripgrep](https://github.com/BurntSushi/ripgrep) + [fd](https://github.com/sharkdp/fd) | Fast file search and find replacement |
| Listing | [eza](https://github.com/eza-community/eza) | Modern `ls` with icons, git status, tree view |
| Paging | [bat](https://github.com/sharkdp/bat) | `cat` with syntax highlighting |
| Jump | [zoxide](https://github.com/ajeetdsouza/zoxide) | Smart `cd` that learns your habits |

## Theme

Everything uses **[Catppuccin Macchiato](https://catppuccin.com)** — a soothing dark palette applied consistently across all tools.

## Structure

```
dotfiles/
├── zshrc                       # Shell config (Oh-My-Zsh, fzf, key bindings)
├── aliases                     # Shell aliases (modern CLI replacements, git, dev)
├── exports                     # Environment variables and PATH
├── ripgreprc                   # Ripgrep defaults
├── scripts/
│   └── install.sh              # Symlink installer with backup
├── starship/
│   └── starship.toml           # Prompt theme and layout
├── wezterm/
│   └── wezterm.lua             # Terminal config (Catppuccin, JetBrains Mono)
├── zellij/
│   └── config.kdl              # Multiplexer config (Catppuccin, key bindings)
└── nvim/
    ├── init.lua                # Bootstrap + lazy.nvim setup
    └── lua/config/
        ├── options.lua         # Editor settings
        ├── keymaps.lua         # Custom key bindings
        └── plugins/
            ├── colorscheme.lua # Catppuccin Macchiato
            ├── editor.lua      # Autopairs, comment, surround, flash, todo
            ├── filetree.lua    # Neo-tree file explorer sidebar
            ├── formatting.lua  # Conform formatter + nvim-lint
            ├── lsp.lua         # Mason, LSP servers, nvim-cmp completion
            ├── telescope.lua   # Fuzzy finder (files, grep, buffers)
            ├── treesitter.lua  # Syntax highlighting + textobjects
            ├── ui.lua          # Lualine, gitsigns, trouble, noice, indent
            ├── whichkey.lua    # Keybinding discovery popup
            └── yazi.lua        # Yazi file manager integration
```

## Quick start

```bash
# 1. Clone
git clone <repo-url> ~/Documents/workspace/dotfiles

# 2. Install tools (see SETUP.md for full list)
# 3. Run the installer
chmod +x scripts/install.sh && ./scripts/install.sh

# 4. Set zsh as default shell
chsh -s $(which zsh)

# 5. Log out and back in
```

See [SETUP.md](SETUP.md) for detailed tool installation instructions.

## Neovim

Built on [lazy.nvim](https://lazy.folke.io) with 36 plugins. Leader key is **Space**.

### Key bindings

| Key | Action |
|---|---|
| `Space e` | Toggle file explorer sidebar (Neo-tree) |
| `Space y` | Open file manager (Yazi) |
| `Space ff` | Find files |
| `Space fg` | Grep in project |
| `Space fb` | Find open buffers |
| `Space fo` | Recent files |
| `Space /` | Fuzzy find in current file |
| `gd / gr` | Go to definition / references |
| `K` | Hover documentation |
| `Space ca` | Code actions |
| `Space cr` | Rename symbol |
| `Space cf` | Format file |
| `Space gb` | Toggle git blame |
| `Space xx` | Diagnostics panel |

Press **Space** in normal mode to see all bindings via which-key.

### LSP servers (auto-installed by Mason)

lua_ls, ts_ls, pyright, rust_analyzer, gopls, bashls, jsonls, yamlls, dockerls

## Acknowledgments

This configuration was crafted with the help of **Claude** (Anthropic's AI) — designed to be clean, modular, and genuinely useful rather than bloated. Every plugin and shortcut was chosen with intent, not just copied from a template.

## License

Personal dotfiles. Use anything you find useful.
