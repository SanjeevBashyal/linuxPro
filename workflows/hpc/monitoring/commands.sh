#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Read-only process and Slurm allocation inspection.

echo "Current user processes"
ps -u "$USER" -o pid,ppid,stat,%cpu,%mem,etime,cmd

if [[ -n "${SLURM_JOB_ID:-}" ]] && command -v scontrol >/dev/null 2>&1; then
    echo
    echo "Slurm environment"
    env | grep '^SLURM_' | sort

    echo
    echo "Current allocation"
    scontrol show job "$SLURM_JOB_ID"

    if command -v sstat >/dev/null 2>&1; then
        sstat -j "${SLURM_JOB_ID}.batch" \
            --format=JobID,AveCPU,AveRSS,MaxRSS || true
    fi
fi

# Copy these inspection commands when needed:
#
# top -u "$USER"
# ldd ./program
# lsof -p PROCESS_ID
# ss -ltnp
