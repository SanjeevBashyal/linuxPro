#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

echo "Operating system"
sed -n '1,12p' /etc/os-release

echo
echo "Desktop session"
printf 'XDG_CURRENT_DESKTOP=%s\n' "${XDG_CURRENT_DESKTOP:-not set}"
printf 'XDG_SESSION_TYPE=%s\n' "${XDG_SESSION_TYPE:-not set}"
gnome-shell --version 2>/dev/null || true

echo
echo "Kernel"
uname -a

echo
echo "CPU and memory"
printf 'Logical CPUs: '
nproc
free -h

echo
echo "Block devices"
lsblk -d -o NAME,SIZE,ROTA,TYPE,MODEL

echo
echo "Graphics"
lspci 2>/dev/null | grep -Ei 'vga|3d|display' || true
