#!/usr/bin/env bash
set -euo pipefail

#######################################################################################################################
# Install ufw
# - It is likely that ufw is already installed - it comes by default on both server and desktop Ubuntu installations.
# - "ubuntu-minimal" probably does not ship it.
#######################################################################################################################

sudo apt-get install -y ufw
