#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

sudo apt install -y \
    build-essential \
    ccache \
    cmake \
    gdb \
    gfortran \
    gh \
    git \
    hyperfine \
    jq \
    just \
    meld \
    ninja-build \
    parallel \
    pre-commit \
    shellcheck \
    shfmt \
    strace \
    valgrind \
    yq

git --version
gcc --version | head -n 1
gfortran --version | head -n 1
cmake --version | head -n 1
shellcheck --version | sed -n '1,2p'
shfmt --version
