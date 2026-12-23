#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

if ! gsettings list-schemas | grep -qx org.gnome.desktop.wm.keybindings; then
    echo "GNOME settings schemas are unavailable." >&2
    exit 1
fi

# Five stable workspaces: code, browser, data, HPC, and communication.
gsettings set org.gnome.mutter dynamic-workspaces false
gsettings set org.gnome.desktop.wm.preferences num-workspaces 5

for workspace in 1 2 3 4 5; do
    gsettings set org.gnome.desktop.wm.keybindings \
        "switch-to-workspace-$workspace" \
        "['<Super><Alt>$workspace']"

    gsettings set org.gnome.desktop.wm.keybindings \
        "move-to-workspace-$workspace" \
        "['<Super><Alt><Shift>$workspace']"
done

# Clear stale direct bindings beyond the configured workspace count.
for workspace in 6 7 8 9; do
    gsettings set org.gnome.desktop.wm.keybindings \
        "switch-to-workspace-$workspace" "[]"

    gsettings set org.gnome.desktop.wm.keybindings \
        "move-to-workspace-$workspace" "[]"
done

echo "Configured five fixed workspaces."
