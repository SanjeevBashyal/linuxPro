#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Locate the repository root so this setup can run from any directory.
repository_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repository_root"

# Scientific packages are intentionally separate because they can be large.
# The paths below use the linuxPro folder layout.

bash workflows/scientific/climate-data/00-install.sh
bash workflows/scientific/geospatial/00-install.sh
bash workflows/scientific/fortran/00-install.sh
