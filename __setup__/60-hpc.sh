#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Locate the repository root so this setup can run from any directory.
repository_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repository_root"

# Install local HPC client utilities. Connections and transfers are manual.
# The guide below uses the linuxPro folder layout.

sudo apt install -y openssh-client rsync tmux rclone

ssh -V
rsync --version | head -n 1
rclone version | head -n 1

# Continue with the copyable commands in workflows/hpc/README.md.
