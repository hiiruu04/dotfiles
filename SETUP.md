# Dotfiles Setup Guide

Run these commands step by step. All configs are in this repo — the `install.sh` script at the end will symlink them into place.

---

## 1. Core CLI Tools (apt)

```bash
sudo apt-get update
sudo apt-get install -y zsh fzf ripgrep fd-find bat neovim curl git zoxide
```

> **Note:** On Ubuntu, `fd` installs as `fdfind`. The aliases file adds an alias for this.
> `bat` may install as `batcat`. The aliases file handles this too.

---

## 2. Oh-My-Zsh (plugin framework for zsh)

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

### Zsh Plugins (install after Oh-My-Zsh)

```bash
# Syntax highlighting — colors commands as you type
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting

# Autosuggestions — suggests commands from history as you type (grey text)
git clone https://github.com/zsh-users/zsh-autosuggestions.git \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions

# Completions — extra tab completions for many tools
git clone https://github.com/zsh-users/zsh-completions.git \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-completions
```

---

## 3. Starship (cross-shell prompt)

```bash
curl -sS https://starship.rs/install.sh | sh
```

---

## 4. WezTerm (terminal emulator with Catppuccin theme)

The dotfiles use **Catppuccin Macchiato** as the unified color palette across all tools. WezTerm has it built-in — no manual color setup needed.

```bash
# Install WezTerm (Ubuntu/Debian)
curl -fsSL https://apt.fury.io/wez/gpg.key | sudo gpg --yes --dearmor -o /etc/apt/keyrings/wezterm-fury.gpg
echo 'deb [signed-by=/etc/apt/keyrings/wezterm-fury.gpg] https://apt.fury.io/wez/ * *' | sudo tee /etc/apt/sources.list.d/wezterm.list
sudo apt-get update
sudo apt-get install -y wezterm
```

> The `install.sh` script (step 9) will symlink the WezTerm config with Catppuccin Macchiato, JetBrains Mono font, and sensible defaults.
> If you don't have JetBrains Mono installed, get it from https://www.jetbrains.com/lp/mono/ or change the font in `wezterm/wezterm.lua`.

### Using a different terminal?

If you prefer another emulator, here's how to get Catppuccin Macchiato:

| Terminal | How to enable |
|----------|--------------|
| **Ghostty** | `theme = catppuccin-macchiato` in config |
| **Kitty** | `include catppuccin-macchiato` (built-in since 0.32) |
| **Alacritty** | Download theme from https://github.com/catppuccin/alacritty |
| **Others** | See https://catppuccin.com for ports |

---

## 5. Zellij (terminal multiplexer) — includes Catppuccin theme

```bash
curl -L https://github.com/zellij-org/zellij/releases/latest/download/zellij-x86_64-unknown-linux-musl.tar.gz \
  | tar xz -C ~/.local/bin/
```

> Make sure `~/.local/bin` is in your PATH (the .zshrc handles this).

---

## 6. Lazygit (terminal git UI)

```bash
LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" \
  | grep -Po '"tag_name": "v\K[^"]*')
curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LAZYGIT_VERSION}_linux_x86_64.tar.gz"
tar xf lazygit.tar.gz lazygit
mv lazygit ~/.local/bin/
rm lazygit.tar.gz
```

---

## 7. Eza (modern ls replacement)

```bash
sudo mkdir -p /etc/apt/keyrings
wget -qO- https://raw.githubusercontent.com/eza-community/eza/main/deb.asc | sudo gpg --dearmor -o /etc/apt/keyrings/gierens.gpg
echo "deb [signed-by=/etc/apt/keyrings/gierens.gpg] http://deb.gierens.de /" | sudo tee /etc/apt/sources.list.d/gierens.list
sudo chmod 644 /etc/apt/keyrings/gierens.gpg /etc/apt/sources.list.d/gierens.list
sudo apt-get update
sudo apt-get install -y eza
```

---

## 8. Change default shell to Zsh

```bash
chsh -s $(which zsh)
```

> Log out and log back in for this to take effect.

---

## 9. Apply dotfiles (symlink configs)

```bash
cd ~/Documents/workspace/dotfiles
chmod +x scripts/install.sh
./scripts/install.sh
```

---

## What you get

### Theme: Catppuccin Macchiato (unified)

All tools share the **Catppuccin Macchiato** dark color palette for a consistent look:

| Component | Theme Source | Config File |
|-----------|-------------|-------------|
| Terminal colors | WezTerm built-in | `wezterm/wezterm.lua` |
| Shell prompt | Starship | `starship/starship.toml` |
| FZF popup | Inline in `.zshrc` | `zshrc` (Catppuccin color flags) |
| Zellij panes | Built-in theme | `zellij/config.kdl` |

To switch to a different palette, update all four locations above. See other Catppuccin flavors at https://catppuccin.com.

### Installed tools

| Tool | Purpose | Key Features |
|------|---------|--------------|
| **WezTerm** | Terminal emulator | Catppuccin theme, GPU-accelerated, Lua config |
| **Zsh + Oh-My-Zsh** | Shell | Smart tab completion, plugins, globbing |
| **Starship** | Prompt | Git status, language versions, cmd duration |
| **Zellij** | Multiplexer | Panes, tabs, layouts, session persistence |
| **fzf** | Fuzzy finder | Ctrl+R history search, Ctrl+T file search |
| **eza** | ls replacement | Colors, git status, tree view, icons |
| **ripgrep (rg)** | Search | Blazing fast code search (replaces grep) |
| **fd** | Find replacement | Fast, intuitive file finding |
| **bat** | Cat replacement | Syntax highlighting, line numbers, git diff |
| **zoxide** | cd replacement | Smart `z` command learns your directories |
| **lazygit** | Git UI | Visual staging, branching, log browsing |
| **Neovim** | Editor | Modern vim, ready for LSP/plugins |

### Keybindings after setup

- `Ctrl+R` — fuzzy search command history
- `Ctrl+T` — fuzzy find files
- `Alt+C` — fuzzy cd into subdirectories
- `z <partial_name>` — jump to frequently visited directories
- `Ctrl+Space` in zellij — zellij mode trigger (see zellij config)
