#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Yazi is optional and is not supplied by the Ubuntu 26.04 APT repository.
# This method needs an existing Rust toolchain.
if ! command -v cargo >/dev/null 2>&1; then
    echo "cargo is missing. Install Rust first or use an upstream Yazi package." >&2
    exit 1
fi

# Optional preview dependencies.
sudo apt install -y \
    ffmpegthumbnailer \
    file \
    fzf \
    imagemagick \
    jq \
    poppler-utils \
    ripgrep \
    unar \
    zoxide

cargo install --locked yazi-fm yazi-cli

yazi --version
