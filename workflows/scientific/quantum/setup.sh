#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Adapted for linuxPro to run from Bash with Conda on PATH. The environment
# named quantum keeps these packages separate from your system Python.
if ! command -v conda >/dev/null 2>&1; then
    echo "Conda is missing. Install it or open a shell where it is on PATH." >&2
    exit 1
fi

conda create --name quantum python=3.12 pip

conda run --name quantum python -m pip install \
    numpy scipy matplotlib jupyterlab \
    qiskit qiskit-aer qiskit-ibm-runtime \
    pennylane dwave-ocean-sdk quimb qutip

# Optional GPU packages. Check your CUDA and driver compatibility first.
# conda run --name quantum python -m pip install cudaq
# conda run --name quantum python -m pip install pennylane-lightning-gpu

# To use the environment in your terminal after setup:
# conda activate quantum
# jupyter lab
