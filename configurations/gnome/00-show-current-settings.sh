#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

if ! gsettings list-schemas | grep -qx org.gnome.desktop.wm.keybindings; then
    echo "GNOME settings schemas are unavailable." >&2
    exit 1
fi

echo "Desktop session"
printf 'XDG_CURRENT_DESKTOP=%s\n' "${XDG_CURRENT_DESKTOP:-not set}"
printf 'XDG_SESSION_TYPE=%s\n' "${XDG_SESSION_TYPE:-not set}"
gnome-shell --version 2>/dev/null || true

echo
echo "Workspace mode"
gsettings get org.gnome.mutter dynamic-workspaces
gsettings get org.gnome.desktop.wm.preferences num-workspaces

echo
echo "Input sources"
gsettings get org.gnome.desktop.input-sources sources

echo
echo "Custom shortcuts"
gsettings get org.gnome.settings-daemon.plugins.media-keys custom-keybindings

echo
echo "Selected existing bindings"
gsettings get org.gnome.settings-daemon.plugins.media-keys terminal
gsettings get org.gnome.desktop.wm.keybindings switch-applications
gsettings get org.gnome.desktop.wm.keybindings switch-input-source
gsettings get org.gnome.shell.keybindings toggle-message-tray
