#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Standard GNOME window and monitor movement.
gsettings set org.gnome.desktop.wm.keybindings maximize "['<Super>Up']"
gsettings set org.gnome.desktop.wm.keybindings unmaximize "['<Super>Down']"
gsettings set org.gnome.desktop.wm.keybindings \
    move-to-monitor-left "['<Super><Shift>Left']"
gsettings set org.gnome.desktop.wm.keybindings \
    move-to-monitor-right "['<Super><Shift>Right']"

# Adjacent workspace navigation remains available in addition to direct numbers.
gsettings set org.gnome.desktop.wm.keybindings \
    switch-to-workspace-up "['<Super>Page_Up', '<Control><Alt>Up']"
gsettings set org.gnome.desktop.wm.keybindings \
    switch-to-workspace-down "['<Super>Page_Down', '<Control><Alt>Down']"
gsettings set org.gnome.desktop.wm.keybindings \
    move-to-workspace-up \
    "['<Super><Shift>Page_Up', '<Control><Shift><Alt>Up']"
gsettings set org.gnome.desktop.wm.keybindings \
    move-to-workspace-down \
    "['<Super><Shift>Page_Down', '<Control><Shift><Alt>Down']"

# Ubuntu's Tiling Assistant is used when available.
tiling_schema="org.gnome.shell.extensions.tiling-assistant"
if gsettings list-schemas | grep -qx "$tiling_schema"; then
    gsettings set "$tiling_schema" tile-left-half "['<Super>Left']"
    gsettings set "$tiling_schema" tile-right-half "['<Super>Right']"
    gsettings set "$tiling_schema" tile-maximize "['<Super>Up']"
    gsettings set "$tiling_schema" restore-window "['<Super>Down']"
fi

echo "Configured window, monitor, and adjacent-workspace shortcuts."
