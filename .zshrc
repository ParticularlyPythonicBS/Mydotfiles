# Zsh configuration — Oh My Zsh + Catppuccin Mocha + Starship + Zoxide + FZF

export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
export EDITOR="nvim"
export VISUAL="nvim"

# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""

# Catppuccin Mocha syntax highlighting (must be sourced before zsh-syntax-highlighting)
[[ -f "$HOME/.zsh/catppuccin_mocha-zsh-syntax-highlighting.zsh" ]] && \
    source "$HOME/.zsh/catppuccin_mocha-zsh-syntax-highlighting.zsh"

plugins=(
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source "$ZSH/oh-my-zsh.sh"

# Catppuccin Mocha colors for fzf
export FZF_DEFAULT_OPTS=" \
--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 \
--color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
--color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
--color=selected-bg:#45475a --multi"

# Shell integrations
if [[ "$TERM" != "dumb" ]]; then
    command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"
fi
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"
command -v fzf >/dev/null 2>&1 && source <(fzf --zsh)

# Lazy-load thefuck (~150ms faster shell startup; loads on first `fuck` invocation)
if command -v thefuck >/dev/null 2>&1; then
    fuck() {
        unfunction fuck
        eval "$(thefuck --alias)"
        fuck "$@"
    }
fi

# Personal aliases
[[ -f "$HOME/.aliases" ]] && source "$HOME/.aliases"
