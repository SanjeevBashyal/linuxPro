#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

marker="# >>> linux-pc tools >>>"

if grep -Fqx "$marker" "$HOME/.bashrc"; then
    echo "Tool initialization block already present."
    exit 0
fi

cat >>"$HOME/.bashrc" <<'EOF'

# >>> linux-pc tools >>>
# fzf binds Ctrl+T for files and Alt+C for directories.
[[ -r /usr/share/doc/fzf/examples/completion.bash ]] &&
    source /usr/share/doc/fzf/examples/completion.bash
[[ -r /usr/share/doc/fzf/examples/key-bindings.bash ]] &&
    source /usr/share/doc/fzf/examples/key-bindings.bash

command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init bash)"
command -v direnv >/dev/null 2>&1 && eval "$(direnv hook bash)"

# Load Atuin after fzf so Ctrl+R belongs to Atuin.
command -v atuin >/dev/null 2>&1 && eval "$(atuin init bash)"
# <<< linux-pc tools <<<
EOF

bash -n "$HOME/.bashrc"
echo "Added fzf, zoxide, direnv, and Atuin initialization."
