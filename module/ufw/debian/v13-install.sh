#!/usr/bin/env bash
set -euo pipefail

# Install UFW explicitly; the Debian cloud image need not include it.
sudo apt-get install -y ufw
