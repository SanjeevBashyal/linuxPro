#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

sudo apt install -y \
    cdo \
    hdf5-tools \
    libeccodes-tools \
    nco \
    netcdf-bin \
    visidata

command -v cdo
command -v ncks
command -v ncdump
command -v h5dump
command -v grib_ls
