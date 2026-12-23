#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Adapted for linuxPro as an SSH reference that takes a host alias.
# From the linuxPro folder, inspect the effective config without connecting:
# bash workflows/hpc/ssh/commands.sh research-cluster

if [[ $# -ne 1 ]]; then
    printf 'Usage: %s HOST_ALIAS\n' "$0" >&2
    exit 2
fi

ssh -G -T -- "$1" | grep -E '^(hostname|user|proxyjump|serveraliveinterval|serveralivecountmax) '

# After setting up the alias in ~/.ssh/config, connect manually:
# ssh research-cluster
#
# Request X11 forwarding only if the application and cluster support it:
# ssh -X research-cluster
#
# Check whether SSH succeeds without a password prompt before automating it:
# ssh -o BatchMode=yes research-cluster true
