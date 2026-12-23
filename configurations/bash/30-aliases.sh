#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

aliases_file="$HOME/.bash_aliases"
marker="# >>> linux-pc aliases >>>"

touch "$aliases_file"

if grep -Fqx "$marker" "$aliases_file"; then
    echo "Alias block already present."
    exit 0
fi

cat >>"$aliases_file" <<'EOF'

# >>> linux-pc aliases >>>
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'

if command -v fdfind >/dev/null 2>&1 && ! command -v fd >/dev/null 2>&1; then
    alias fd='fdfind'
fi

if command -v batcat >/dev/null 2>&1 && ! command -v bat >/dev/null 2>&1; then
    alias bat='batcat'
fi

if command -v eza >/dev/null 2>&1; then
    alias ls='eza'
    alias ll='eza -lah --git'
    alias la='eza -a'
    alias lt='eza --tree --level=2'
else
    alias ll='ls -alF'
    alias la='ls -A'
fi

if command -v lazygit >/dev/null 2>&1; then
    alias lg='lazygit'
fi
# <<< linux-pc aliases <<<
EOF

bash -n "$aliases_file"
echo "Added aliases to $aliases_file"
