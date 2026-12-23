#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -e

# Monitoring and troubleshooting tools. Hardware-changing commands such as
# sensors-detect are intentionally not run here.
sudo apt install -y \
    btop \
    fwupd \
    inxi \
    iotop \
    lm-sensors \
    lsof \
    powertop \
    smartmontools \
    sysstat

btop --version
inxi --version | head -n 1
