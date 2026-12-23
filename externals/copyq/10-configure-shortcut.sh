#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

schema="org.gnome.settings-daemon.plugins.media-keys"
base_paths="['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/linux-pc-fsearch/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/linux-pc-code/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/linux-pc-lazygit/']"
copyq_paths="['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/linux-pc-fsearch/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/linux-pc-code/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/linux-pc-lazygit/', '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/linux-pc-copyq/']"
copyq_path="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/linux-pc-copyq/"

current_paths="$(gsettings get "$schema" custom-keybindings)"

case "$current_paths" in
    "@as []" | "$base_paths" | "$copyq_paths") ;;
    *)
        echo "Custom GNOME shortcuts already exist and were not replaced:" >&2
        echo "$current_paths" >&2
        echo "Add CopyQ manually or merge the paths in this script." >&2
        exit 1
        ;;
esac

gsettings set "$schema.custom-keybinding:$copyq_path" name "CopyQ clipboard"
gsettings set "$schema.custom-keybinding:$copyq_path" command "copyq menu"
gsettings set "$schema.custom-keybinding:$copyq_path" binding "<Super>k"
gsettings set "$schema" custom-keybindings "$copyq_paths"

echo "CopyQ clipboard history: Super+K"
