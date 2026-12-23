#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Locate the repository root so this setup can run from any directory.
repository_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repository_root"

# Simple Ubuntu-packaged external tools.

bash externals/install.sh

# Yazi is optional because it is not supplied by the Ubuntu 26.04 APT
# repository. See externals/yazi/README.md before running its installer.
