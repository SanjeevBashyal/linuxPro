#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Safe cleanup inspection. Running this script does not remove packages or
# cached files.

echo "Packages APT considers removable"
apt-get --simulate autoremove

echo
echo "Downloaded APT package cache"
du -sh /var/cache/apt/archives 2>/dev/null || true

echo
echo "Home-directory disk use"
du -sh "$HOME"

# After reviewing the output, these cleanup commands can be copied and run
# separately. They are intentionally commented so this reference is safe:
#
# sudo apt autoremove
# sudo apt clean
#
# Interactive disk inspection:
#
# ncdu "$HOME"
# sudo ncdu /
