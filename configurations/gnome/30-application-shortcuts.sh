#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

media_schema="org.gnome.settings-daemon.plugins.media-keys"
custom_schema="org.gnome.settings-daemon.plugins.media-keys.custom-keybinding"

fsearch_path="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/linux-pc-fsearch/"
code_path="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/linux-pc-code/"
lazygit_path="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/linux-pc-lazygit/"

expected_paths="['$fsearch_path', '$code_path', '$lazygit_path']"
current_paths="$(gsettings get "$media_schema" custom-keybindings)"

case "$current_paths" in
    "@as []" | "$expected_paths") ;;
    *)
        echo "Custom GNOME shortcuts already exist and were not replaced:" >&2
        echo "$current_paths" >&2
        echo "Merge them manually with the paths in this script." >&2
        exit 1
        ;;
esac

# Built-in GNOME launcher keys.
gsettings set "$media_schema" terminal "['<Super>t']"
gsettings set "$media_schema" home "['<Super>e']"
gsettings set "$media_schema" www "['<Super>b']"

# Indexed file search.
gsettings set "$custom_schema:$fsearch_path" name "FSearch"
gsettings set "$custom_schema:$fsearch_path" command "fsearch"
gsettings set "$custom_schema:$fsearch_path" binding "<Super>f"

# Source-code editor.
gsettings set "$custom_schema:$code_path" name "Visual Studio Code"
gsettings set "$custom_schema:$code_path" command "code"
gsettings set "$custom_schema:$code_path" binding "<Super>c"

# Git dashboard in a dedicated terminal.
gsettings set "$custom_schema:$lazygit_path" name "LazyGit"
gsettings set "$custom_schema:$lazygit_path" \
    command "kitty --class lazygit -e lazygit"
gsettings set "$custom_schema:$lazygit_path" binding "<Super>g"

gsettings set "$media_schema" custom-keybindings "$expected_paths"

echo "Configured GNOME application shortcuts."
