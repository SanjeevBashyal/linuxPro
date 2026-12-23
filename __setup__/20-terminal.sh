#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Locate the repository root so this setup can run from any directory.
repository_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repository_root"

# Terminal and interactive-shell tools.

bash externals/kitty/00-install.sh
bash externals/tmux/00-install.sh
bash externals/atuin/00-install.sh

# Apply the small reference configurations after making one-time backups.
bash externals/kitty/10-configure.sh
bash externals/tmux/10-configure.sh
bash externals/atuin/10-configure.sh

# Back up and add the small Bash configuration blocks.
bash configurations/bash/00-backup-bashrc.sh
bash configurations/bash/10-history.sh
bash configurations/bash/20-path.sh
bash configurations/bash/30-aliases.sh
bash configurations/bash/40-functions.sh
bash configurations/bash/50-tool-initialization.sh
