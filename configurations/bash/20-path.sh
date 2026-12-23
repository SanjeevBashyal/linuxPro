#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

marker="# >>> linux-pc path >>>"

if grep -Fqx "$marker" "$HOME/.bashrc"; then
    echo "PATH block already present."
    exit 0
fi

cat >>"$HOME/.bashrc" <<'EOF'

# >>> linux-pc path >>>
case ":$PATH:" in
    *:"$HOME/.local/bin":*) ;;
    *) export PATH="$HOME/.local/bin:$PATH" ;;
esac

case ":$PATH:" in
    *:"$HOME/go/bin":*) ;;
    *) export PATH="$HOME/go/bin:$PATH" ;;
esac
# <<< linux-pc path <<<
EOF

bash -n "$HOME/.bashrc"
echo "Added user-local and Go binary directories."
