#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Locate the repository root so this setup can run from any directory.
repository_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repository_root"

# Every command below can also be copied and run separately from the root.

bash system/show-system-info.sh
bash system/update-system.sh
bash system/install-base-packages.sh
