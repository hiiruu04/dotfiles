#!/usr/bin/env bash
# ── Dotfiles Symlink Installer ──────────────────────────────────────
# Run: chmod +x scripts/install.sh && ./scripts/install.sh
#
# This creates symlinks from your home directory to the dotfiles repo.
# Existing files are backed up with .backup suffix.

set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")/.." && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup-$(date +%Y%m%d%H%M%S)"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

info()  { echo -e "${GREEN}[link]${NC} $1"; }
warn()  { echo -e "${YELLOW}[skip]${NC} $1"; }

backup_file() {
    local target="$1"
    if [[ -e "$target" && ! -L "$target" ]]; then
        mkdir -p "$BACKUP_DIR"
        mv "$target" "$BACKUP_DIR/$(basename "$target")"
        info "Backed up $target -> $BACKUP_DIR/"
    fi
}

link() {
    local src="$DOTFILES/$1"
    local dest="$HOME/$2"

    if [[ ! -e "$src" ]]; then
        warn "Source not found: $src"
        return
    fi

    backup_file "$dest"

    # Remove broken symlink if exists
    [[ -L "$dest" ]] && rm "$dest"

    mkdir -p "$(dirname "$dest")"
    ln -s "$src" "$dest"
    info "$dest -> $src"
}

# ── Create symlinks ─────────────────────────────────────────────────
echo "Linking dotfiles from $DOTFILES ..."
echo ""

# Shell
link "zshrc"    ".zshrc"
link "aliases"  ".aliases"
link "exports"  ".exports"

# Tools
link "starship/starship.toml"  ".config/starship.toml"
link "zellij/config.kdl"       ".config/zellij/config.kdl"
link "wezterm/wezterm.lua"     ".config/wezterm/wezterm.lua"
link "ripgreprc"                ".ripgreprc"
link "nvim"                      ".config/nvim"

# ── Post-install ─────────────────────────────────────────────────────
echo ""
echo "Done! Symlinks created."
echo ""

if [[ -d "$BACKUP_DIR" ]]; then
    echo "Backups saved to: $BACKUP_DIR"
fi

echo ""
echo "Next steps:"
echo "  1. Follow SETUP.md to install tools"
echo "  2. Run: chsh -s \$(which zsh)"
echo "  3. Log out and back in"
echo "  4. Open a terminal and enjoy!"
