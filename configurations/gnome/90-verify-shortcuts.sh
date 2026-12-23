#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

if ! gsettings list-schemas | grep -qx org.gnome.desktop.wm.keybindings; then
    echo "GNOME settings schemas are unavailable; skipping shortcut checks."
    exit 0
fi

echo "Workspace mode"
printf 'dynamic: '
gsettings get org.gnome.mutter dynamic-workspaces
printf 'count:   '
gsettings get org.gnome.desktop.wm.preferences num-workspaces

echo
echo "Direct workspace shortcuts"
for workspace in 1 2 3 4 5; do
    printf 'workspace %s: ' "$workspace"
    gsettings get org.gnome.desktop.wm.keybindings \
        "switch-to-workspace-$workspace"
done

echo
echo "Application shortcuts"
gsettings get org.gnome.settings-daemon.plugins.media-keys terminal
gsettings get org.gnome.settings-daemon.plugins.media-keys home
gsettings get org.gnome.settings-daemon.plugins.media-keys www
gsettings get org.gnome.settings-daemon.plugins.media-keys custom-keybindings

echo
echo "Bindings intentionally preserved"
printf 'input source: '
gsettings get org.gnome.desktop.wm.keybindings switch-input-source
printf 'notifications: '
gsettings get org.gnome.shell.keybindings toggle-message-tray
printf 'window menu: '
gsettings get org.gnome.desktop.wm.keybindings activate-window-menu
