#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Safe NetCDF inspection. Pass one NetCDF file as the first argument.
# The usage example uses the linuxPro folder layout.

input_file="${1:-}"

if [[ -z "$input_file" ]]; then
    echo "Usage: bash workflows/scientific/netcdf/commands.sh INPUT.nc" >&2
    exit 0
fi

if [[ ! -f "$input_file" ]]; then
    echo "File not found: $input_file" >&2
    exit 1
fi

echo "NetCDF header"
ncdump -h "$input_file"

echo
echo "CDO summary"
cdo sinfo "$input_file"
cdo showname "$input_file"
cdo griddes "$input_file"

echo
echo "NCO metadata"
ncks -m "$input_file"

# Processing examples are commented because they create output files. Copy one
# block, choose an output path, and run it separately.

# Calculate a time mean:
#
# cdo timmean "$input_file" time-mean.nc

# Select variables:
#
# cdo select,name=pr,tas "$input_file" selected.nc

# Display one variable:
#
# ncdump -v precipitation "$input_file"
# ncks -H -C -v precipitation "$input_file"

# Compress an existing file:
#
# ncks -4 -L 4 "$input_file" compressed.nc

# Process independent files in parallel. Keep -j within allocated HPC CPUs:
#
# find . -name '*.nc' -print0 |
#     parallel -0 -j 4 'cdo timmean {} {.}-timmean.nc'
