#!/usr/bin/env bash
set -euo pipefail

# Install common command-line utilities from the Debian repositories.
sudo apt-get install -y curl wget git tree htop zip unzip ncdu jq just
