#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Locate the repository root so this setup can run from any directory.
repository_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repository_root"

# Show selected current configuration without making changes.
# The paths below use the linuxPro folder layout.

bash configurations/gnome/90-verify-shortcuts.sh
bash workflows/development/verify-language-managers.sh
