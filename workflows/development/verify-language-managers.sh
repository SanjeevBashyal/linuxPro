#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

commands=(
    uv
    pixi
    python3
    conda
    mamba
    julia
    go
)

for command_name in "${commands[@]}"; do
    if command -v "$command_name" >/dev/null 2>&1; then
        printf '%-10s %s\n' "$command_name" "$(command -v "$command_name")"
    else
        printf '%-10s %s\n' "$command_name" "not installed"
    fi
done
