#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Refresh package metadata. Upgrades are shown but not installed automatically.
sudo apt update

echo
echo "Available upgrades"
apt list --upgradable 2>/dev/null || true

echo
echo "Review the list above. To install normal upgrades manually, run:"
echo "sudo apt upgrade"
