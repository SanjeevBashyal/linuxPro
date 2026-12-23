#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Adapted for linuxPro with a generic SSH alias and explicit usage checks.
# This script previews an rsync transfer. It does not write or delete files.
# A remote preview can still connect and ask you to authenticate.
#
# Upload preview from the linuxPro root:
# bash workflows/hpc/file-transfer/rsync-dry-run.sh ./project/ research-cluster:/remote/path/project/
#
# Download preview:
# bash workflows/hpc/file-transfer/rsync-dry-run.sh research-cluster:/remote/path/results/ ./results/

if [[ $# -ne 2 || -z "$1" || -z "$2" ]]; then
    printf 'Usage: %s SOURCE DESTINATION\n' "$0" >&2
    exit 2
fi

rsync \
    --archive \
    --verbose \
    --human-readable \
    --partial \
    --info=progress2 \
    --dry-run \
    --exclude .git \
    -- "$1" "$2"

# After reviewing the preview, copy the rsync command with your actual source
# and destination and remove --dry-run to perform the transfer.
# A trailing slash on the source copies its contents rather than the folder.
