#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Locate the repository root so this setup can run from any directory.
repository_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repository_root"

# GNOME and desktop applications.
# Run inside a GNOME desktop session.

bash configurations/gnome/00-show-current-settings.sh
bash configurations/gnome/10-backup-settings.sh
bash configurations/gnome/20-workspaces.sh
bash configurations/gnome/30-application-shortcuts.sh
bash configurations/gnome/40-window-shortcuts.sh
bash configurations/gnome/90-verify-shortcuts.sh

# Clipboard history is optional:
# bash externals/copyq/00-install.sh
# bash externals/copyq/10-configure-shortcut.sh
