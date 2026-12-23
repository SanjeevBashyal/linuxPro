#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Adapted for linuxPro with a path you choose for your OpenFOAM installation.
# Copy both lines into the shell where you will run OpenFOAM. Replace the
# example path with the etc/bashrc file from your installed OpenFOAM version.
#
# openfoam_bashrc="/path/to/openfoam/etc/bashrc"
# source "$openfoam_bashrc"

# Run this script from that terminal to check the selected environment.
if ! command -v foamVersion >/dev/null 2>&1; then
    echo "foamVersion is unavailable. Load your OpenFOAM environment using the example above." >&2
    exit 1
fi

foamVersion
