#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Language-manager reference with portable local-configuration examples.
# Running this file only reports installed tools. Configuration commands that
# modify ~/.bashrc are kept as commented, copyable blocks below.

for command_name in conda mamba uv pixi julia juliaup go nvm; do
    if command -v "$command_name" >/dev/null 2>&1; then
        printf '%-10s %s\n' "$command_name" "$(command -v "$command_name")"
    else
        printf '%-10s %s\n' "$command_name" "not installed"
    fi
done

# Miniforge: keep one generated Conda initialization block.
#
# "$HOME/miniforge3/bin/conda" init bash
# conda config --set auto_activate_base false
#
# Mamba normally works after activating a Miniforge environment and does not
# need a second shell hook.

# NVM can be loaded only in shells that need Node version switching. Copy this
# function to ~/.bashrc.local:
#
# nvm-load() {
#     export NVM_DIR="$HOME/.nvm"
#     source "$NVM_DIR/nvm.sh"
#     source "$NVM_DIR/bash_completion"
# }

# Go uses $HOME/go/bin by default. Avoid executing `go env GOPATH` at every
# shell startup:
#
# export PATH="$HOME/go/bin:$PATH"

# uv and Pixi normally install under these user directories:
#
# export PATH="$HOME/.pixi/bin:$HOME/.local/bin:$PATH"

# Keep machine-specific paths and tool settings in a file in your home directory.
# Add this line to ~/.bashrc after creating the file:
#
# [[ -r "$HOME/.bashrc.local" ]] && source "$HOME/.bashrc.local"
