#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only

# Reference ~/.bashrc for a clean Ubuntu installation.
# This file is not installed automatically.

case $- in
    *i*) ;;
    *) return ;;
esac

HISTCONTROL=ignoreboth:erasedups
HISTSIZE=50000
HISTFILESIZE=100000
HISTTIMEFORMAT='%F %T  '
shopt -s histappend
shopt -s checkwinsize

case ":$PATH:" in
    *:"$HOME/.local/bin":*) ;;
    *) export PATH="$HOME/.local/bin:$PATH" ;;
esac

case ":$PATH:" in
    *:"$HOME/go/bin":*) ;;
    *) export PATH="$HOME/go/bin:$PATH" ;;
esac

if [[ -f "$HOME/.bash_aliases" ]]; then
    # shellcheck source=/dev/null
    source "$HOME/.bash_aliases"
fi

if [[ -f "$HOME/.bash_functions" ]]; then
    # shellcheck source=/dev/null
    source "$HOME/.bash_functions"
fi

if ! shopt -oq posix; then
    if [[ -r /usr/share/bash-completion/bash_completion ]]; then
        # shellcheck source=/dev/null
        source /usr/share/bash-completion/bash_completion
    fi
fi

if [[ -r /usr/share/doc/fzf/examples/completion.bash ]]; then
    # shellcheck source=/dev/null
    source /usr/share/doc/fzf/examples/completion.bash
fi

if [[ -r /usr/share/doc/fzf/examples/key-bindings.bash ]]; then
    # shellcheck source=/dev/null
    source /usr/share/doc/fzf/examples/key-bindings.bash
fi

command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init bash)"
command -v direnv >/dev/null 2>&1 && eval "$(direnv hook bash)"
command -v atuin >/dev/null 2>&1 && eval "$(atuin init bash)"
