#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Locate the repository root so this setup can run from any directory.
repository_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repository_root"

# General software-development tools. Updated for the linuxPro folder layout.

bash workflows/development/install-development-tools.sh
bash configurations/git/configure-git.sh
bash workflows/development/verify-language-managers.sh

# Set your Git identity separately. See configurations/git/README.md.
