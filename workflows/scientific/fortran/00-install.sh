#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

sudo apt install -y \
    cmake \
    gdb \
    gfortran \
    hwloc \
    libopenmpi-dev \
    ninja-build \
    openmpi-bin \
    valgrind

gfortran --version | head -n 1
cmake --version | head -n 1
mpirun --version | head -n 1
command -v hwloc-info
valgrind --version
