#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Simple Ubuntu-packaged tools that need no special installation procedure.
# Each block can be copied and run independently.
# linuxPro includes an optional GitLab CLI install command.

# Fast file search, navigation, display, and disk inspection:
#
# bat       - display text files with syntax highlighting and Git changes.
# duf       - show mounted filesystems and free disk space in a readable table.
# eza       - modern replacement for ls with colors, trees, and Git status.
# fd-find   - fast and user-friendly filename search; command is fdfind.
# fzf       - interactively select files, directories, or piped terminal text.
# ncdu      - navigate disk usage interactively and locate large directories.
# ripgrep   - recursively search file contents; command is rg.
# trash-cli - move files to the desktop trash instead of permanently deleting.
# zoxide    - jump to frequently used directories with z and zi.
sudo apt install -y \
    bat \
    duf \
    eza \
    fd-find \
    fzf \
    ncdu \
    ripgrep \
    trash-cli \
    zoxide

# Desktop search and project-specific shell environments:
#
# direnv  - load and unload project environment variables from .envrc files.
# fsearch - find filenames instantly using an indexed graphical search.
sudo apt install -y \
    direnv \
    fsearch

# Git terminal interfaces:
#
# git-delta - render readable, syntax-highlighted Git diffs.
# lazygit   - perform common Git operations in a keyboard-driven interface.
sudo apt install -y \
    git-delta \
    lazygit

# Verify the Ubuntu command names.
command -v batcat
command -v direnv
command -v duf
command -v eza
command -v fdfind
command -v fsearch
command -v fzf
command -v lazygit
command -v ncdu
command -v rg
command -v trash-put
command -v zoxide
command -v delta

# Optional: glab works with GitLab issues and merge requests from the terminal.
# sudo apt install glab
