# ── Oh-My-Zsh ────────────────────────────────────────────────────────
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""  # Starship handles the prompt

# Plugins (install the 3 external ones — see SETUP.md)
plugins=(
  git
  z                    # directory jumping (built-in)
  fzf                  # fuzzy finder integration
  zsh-completions      # extra tab completions
  zsh-autosuggestions  # grey history suggestions
  zsh-syntax-highlighting  # colors as you type
)

# Completion settings
autoload -Uz compinit && compinit -u
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

source $ZSH/oh-my-zsh.sh

# ── Source modular config files ──────────────────────────────────────
[[ -f ~/.aliases ]]   && source ~/.aliases
[[ -f ~/.exports ]]   && source ~/.exports
[[ -f ~/.local_funcs ]] && source ~/.local_funcs  # your personal funcs (not in dotfiles)

# ── Key bindings ─────────────────────────────────────────────────────
bindkey -e                                          # Emacs-style keys
bindkey '^[[A' history-search-backward              # Up = search by prefix
bindkey '^[[B' history-search-forward               # Down = search by prefix
bindkey '^[[1;5C' forward-word                      # Ctrl+Right = skip word
bindkey '^[[1;5D' backward-word                     # Ctrl+Left  = skip word

# ── History ──────────────────────────────────────────────────────────
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_DUPS      # skip duplicate commands
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_FIND_NO_DUPS
setopt SHARE_HISTORY          # share history across terminals
setopt CORRECT                # spell-check commands

# ── Starship prompt ──────────────────────────────────────────────────
eval "$(starship init zsh)"

# ── Zoxide (smart cd) ────────────────────────────────────────────────
eval "$(zoxide init zsh)"

# ── FZF default options ─────────────────────────────────────────────
export FZF_DEFAULT_OPTS="
  --height 40%
  --layout=reverse
  --border
  --color=bg+:#363a4f,bg:#24273a,spinner:#f4dbd6,hl:#ed8796
  --color=fg:#cad3f5,header:#ed8796,info:#c6a0f6,pointer:#f4dbd6
  --color=marker:#f4dbd6,fg+:#cad3f5,prompt:#c6a0f6,hl+:#ed8796
"
export FZF_CTRL_T_OPTS="--preview 'bat --style=numbers --color=always {} 2>/dev/null || cat {}' --preview-window=right:60%:wrap"
export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --color=always {} 2>/dev/null || ls {}'"
