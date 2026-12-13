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

# Local personal overrides & secrets
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
