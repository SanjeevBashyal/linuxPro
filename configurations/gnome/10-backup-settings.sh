#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

timestamp="$(date +%Y%m%d-%H%M%S)"
backup_dir="$HOME/.local/state/linux-pc/gnome"

mkdir -p "$backup_dir"

dconf dump /org/gnome/desktop/wm/ >"$backup_dir/wm-$timestamp.dconf"
dconf dump /org/gnome/mutter/ >"$backup_dir/mutter-$timestamp.dconf"
dconf dump /org/gnome/shell/ >"$backup_dir/shell-$timestamp.dconf"
dconf dump /org/gnome/settings-daemon/plugins/media-keys/ \
    >"$backup_dir/media-keys-$timestamp.dconf"

echo "GNOME settings saved under:"
echo "$backup_dir"
