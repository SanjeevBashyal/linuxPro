#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

functions_file="$HOME/.bash_functions"
functions_marker="# >>> linux-pc functions >>>"
loader_marker="# >>> linux-pc functions loader >>>"

touch "$functions_file"

if ! grep -Fqx "$functions_marker" "$functions_file"; then
    cat >>"$functions_file" <<'EOF'

# >>> linux-pc functions >>>
mkcd() {
    mkdir -p -- "$1" && builtin cd -- "$1"
}

cdf() {
    local selected_directory
    selected_directory="$(
        fdfind --type directory --hidden \
            --exclude .git \
            . "${1:-.}" 2>/dev/null |
            fzf
    )"
    [[ -n "$selected_directory" ]] && builtin cd -- "$selected_directory"
}

y() {
    local temporary_file current_directory
    temporary_file="$(mktemp -t yazi-cwd.XXXXXX)"
    command yazi "$@" --cwd-file="$temporary_file"
    IFS= read -r -d '' current_directory <"$temporary_file" || true
    if [[ -n "$current_directory" && "$current_directory" != "$PWD" && -d "$current_directory" ]]; then
        builtin cd -- "$current_directory"
    fi
    command rm -f -- "$temporary_file"
}
# <<< linux-pc functions <<<
EOF
fi

if ! grep -Fqx "$loader_marker" "$HOME/.bashrc"; then
    cat >>"$HOME/.bashrc" <<'EOF'

# >>> linux-pc functions loader >>>
if [[ -f "$HOME/.bash_functions" ]]; then
    source "$HOME/.bash_functions"
fi
# <<< linux-pc functions loader <<<
EOF
fi

bash -n "$functions_file"
bash -n "$HOME/.bashrc"
echo "Added reusable functions and their Bash loader."
