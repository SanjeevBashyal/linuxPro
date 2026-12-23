#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

marker="# >>> linux-pc history >>>"

if grep -Fqx "$marker" "$HOME/.bashrc"; then
    echo "History block already present."
    exit 0
fi

cat >>"$HOME/.bashrc" <<'EOF'

# >>> linux-pc history >>>
HISTCONTROL=ignoreboth:erasedups
HISTSIZE=50000
HISTFILESIZE=100000
HISTTIMEFORMAT='%F %T  '
shopt -s histappend
# <<< linux-pc history <<<
EOF

bash -n "$HOME/.bashrc"
echo "Added Bash history settings."
