#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

bashrc="$HOME/.bashrc"
backup="$HOME/.bashrc.before-linux-pc"

if [[ ! -f "$bashrc" ]]; then
    touch "$bashrc"
    echo "Created: $bashrc"
fi

if [[ ! -e "$backup" ]]; then
    cp -a "$bashrc" "$backup"
    echo "Backup: $backup"
else
    echo "Backup already exists: $backup"
fi
