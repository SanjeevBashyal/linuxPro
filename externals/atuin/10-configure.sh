#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
config_dir="$HOME/.config/atuin"
config_file="$config_dir/config.toml"
backup_file="$config_file.before-linux-pc"

mkdir -p "$config_dir"

if [[ -f "$config_file" && ! -e "$backup_file" ]]; then
    cp -a "$config_file" "$backup_file"
    echo "Backup: $backup_file"
fi

install -m 0600 "$script_dir/config.toml" "$config_file"
echo "Installed: $config_file"
