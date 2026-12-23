#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

sudo apt install -y \
    gdal-bin \
    proj-bin \
    proj-data

gdalinfo --version
proj 2>&1 | head -n 1 || true
