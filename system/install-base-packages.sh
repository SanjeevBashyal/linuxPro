#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Common prerequisites used by the rest of the repository.
# linuxPro uses Ubuntu's 7zip package for archive support.
sudo apt install -y \
    7zip \
    bash-completion \
    build-essential \
    ca-certificates \
    curl \
    desktop-file-utils \
    git \
    software-properties-common \
    unzip \
    wget \
    xdg-utils \
    zip

git --version
curl --version | head -n 1
