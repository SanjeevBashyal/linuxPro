#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Environment Modules and Lmod reference.
# Run this file after connecting to an HPC system.

if ! type module >/dev/null 2>&1; then
    echo "The module command is unavailable in this shell." >&2
    exit 0
fi

echo "Currently loaded modules"
module list

# Discovery commands can produce long output, so copy the required block:
#
# module avail
# module spider
# module spider SOFTWARE_NAME

# Inspect and load software:
#
# module show SOFTWARE_NAME
# module load SOFTWARE_NAME
# module list

# Change or clear the current environment:
#
# module swap OLD_MODULE NEW_MODULE
# module purge

# Save and restore a collection only when cluster policy supports it:
#
# module save project-name
# module restore project-name
