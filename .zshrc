# ─────────────────────────────────────────────────────────────
# Powerlevel10k instant prompt
# ─────────────────────────────────────────────────────────────

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
    source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi


# ─────────────────────────────────────────────────────────────
# Environment
# ─────────────────────────────────────────────────────────────

export EDITOR="nvim"
export VISUAL="nvim"




# ─────────────────────────────────────────────────────────────
# PATH
# ─────────────────────────────────────────────────────────────

typeset -U path

path=(
    "$HOME/.local/bin"
    "$HOME/.opencode/bin"
    "${KREW_ROOT:-$HOME/.krew}/bin"
    "$HOME/go/bin"
    $path
)


# ─────────────────────────────────────────────────────────────
# Oh My Zsh
# ─────────────────────────────────────────────────────────────

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
    git
    sudo
    docker
    zsh-completions
    zsh-autopair
    zsh-autosuggestions
    fast-syntax-highlighting
)

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
    source "$ZSH/oh-my-zsh.sh"
else
    autoload -Uz compinit
    compinit
fi

[[ -f "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"


# ─────────────────────────────────────────────────────────────
# Runtime managers
# ─────────────────────────────────────────────────────────────

# Node Version Manager
export NVM_DIR="$HOME/.nvm"

[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
[[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"


# ─────────────────────────────────────────────────────────────
# CLI integrations
# ─────────────────────────────────────────────────────────────

# Fuzzy finder
if command -v fzf >/dev/null 2>&1; then
    eval "$(fzf --zsh)"
fi

# Smart directory navigation
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
fi

# Corporate Harness completions
if [[ -r "$HOME/.harness/completions/harnessctl.zsh" ]]; then
    source "$HOME/.harness/completions/harnessctl.zsh"
fi


# ─────────────────────────────────────────────────────────────
# Aliases
# ─────────────────────────────────────────────────────────────

# File listing

if command -v eza >/dev/null 2>&1; then
    alias ls='eza --group-directories-first'
    alias l='eza -la --icons --group-directories-first'
    alias ll='eza -l --icons --git --group-directories-first'
    alias la='eza -la --icons --group-directories-first'
    alias lt='eza --tree --level=2 --icons'
fi

# File preview
if command -v batcat >/dev/null 2>&1; then
    alias bat='batcat --paging=never'
elif command -v bat >/dev/null 2>&1; then
    alias bat='bat --paging=never'
fi


# ─────────────────────────────────────────────────────────────
# Functions
# ─────────────────────────────────────────────────────────────

# Yazi: change directory on exit
function y() {
    local tmp cwd result

    tmp="$(mktemp -t 'yazi-cwd.XXXXXX')" || return 1

    command yazi "$@" --cwd-file="$tmp"
    result=$?

    cwd="$(< "$tmp")"
    command rm -f -- "$tmp"

    if [[ -n "$cwd" && "$cwd" != "$PWD" && -d "$cwd" ]]; then
        builtin cd -- "$cwd"
    fi

    return "$result"
}

# Copy files to Wayland clipboard
function cf() {
    if (( $# == 0 )); then
        echo "Usage: cf <file> [files...]" >&2
        return 1
    fi

    python3 -c '
from pathlib import Path
import subprocess
import sys

try:
    uris = [
        Path(p).expanduser().resolve(strict=True).as_uri()
        for p in sys.argv[1:]
    ]

    subprocess.run(
        ["wl-copy", "--type", "text/uri-list"],
        input=("\r\n".join(uris) + "\r\n").encode(),
        check=True,
    )
except (OSError, subprocess.CalledProcessError) as exc:
    print(f"cf: {exc}", file=sys.stderr)
    sys.exit(1)
' "$@"
}

# File path completion for cf
compdef _files cf

# ─────────────────────────────────────────────────────────────
# Private configuration
# ─────────────────────────────────────────────────────────────

if [[ -r "$HOME/.config/zsh/secrets.zsh" ]]; then
    source "$HOME/.config/zsh/secrets.zsh"
fi
