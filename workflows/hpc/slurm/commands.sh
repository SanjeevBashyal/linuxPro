#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Safe Slurm overview. Job submission, allocation, and cancellation commands
# are commented below and must be copied deliberately.

if ! command -v sinfo >/dev/null 2>&1; then
    echo "Slurm client commands are unavailable in this shell." >&2
    exit 0
fi

sinfo
squeue --me
sprio --user="$USER"

# Request an interactive allocation:
#
# salloc --time=01:00:00 --cpus-per-task=4 --mem=8G
# srun --pty bash

# Submit and inspect a batch job:
#
# sbatch job.sh
# squeue --me
# scontrol show job JOB_ID

# Inspect a completed job:
#
# sacct -j JOB_ID --format=JobID,State,Elapsed,AllocCPUS,MaxRSS,ExitCode

# Cancel only a known job:
#
# scancel JOB_ID

# Live queue view:
#
# watch -n 5 "squeue -u $USER"
