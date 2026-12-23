#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Adapted for linuxPro with shareable defaults and limited output.
# This changes Git defaults for the current user across repositories.
if [[ -f "$HOME/.gitconfig" && ! -e "$HOME/.gitconfig.before-linux-pc" ]]; then
    cp -a "$HOME/.gitconfig" "$HOME/.gitconfig.before-linux-pc"
    printf 'Backup: %s\n' "$HOME/.gitconfig.before-linux-pc"
fi

git config --global init.defaultBranch main
git config --global fetch.prune true
git config --global pull.ff only
git config --global push.autoSetupRemote true
git config --global rerere.enabled true

if command -v delta >/dev/null 2>&1; then
    git config --global core.pager delta
    git config --global interactive.diffFilter 'delta --color-only'
    git config --global delta.navigate true
    git config --global merge.conflictStyle zdiff3
fi

printf 'Applied generic Git defaults. See configurations/git/README.md for commit identity.\n'
