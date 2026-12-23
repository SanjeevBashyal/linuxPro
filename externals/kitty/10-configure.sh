#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# In linuxPro this step only copies the config. Run 00-install.sh for Kitty.
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
config_dir="$HOME/.config/kitty"
config_file="$config_dir/kitty.conf"
backup_file="$config_file.before-linux-pc"

mkdir -p "$config_dir"

if [[ -f "$config_file" && ! -e "$backup_file" ]]; then
    cp -a "$config_file" "$backup_file"
    echo "Backup: $backup_file"
fi

install -m 0644 "$script_dir/kitty.conf" "$config_file"
echo "Installed: $config_file"
