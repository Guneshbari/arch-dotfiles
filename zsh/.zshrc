# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# --------------------------------------------------
# Omarchy Zsh
# --------------------------------------------------

[[ -f /usr/share/omarchy-zsh/shell/zoptions ]] && \
    source /usr/share/omarchy-zsh/shell/zoptions

[[ -f /usr/share/omarchy-zsh/shell/all ]] && \
    source /usr/share/omarchy-zsh/shell/all

# --------------------------------------------------
# Personal configuration
# --------------------------------------------------

# Local binaries (prepend so user scripts take precedence)
export PATH="$HOME/.local/bin:$PATH"

# Faster fzf file/directory discovery with fd + bat preview
if command -v fd >/dev/null 2>&1; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
fi
if command -v bat >/dev/null 2>&1; then
    export FZF_CTRL_T_OPTS="--preview 'bat --style=numbers --color=always --line-range :300 {}'"
fi

# Zsh plugins
[[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Local personal overrides & secrets
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

# Must be sourced last
[[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
