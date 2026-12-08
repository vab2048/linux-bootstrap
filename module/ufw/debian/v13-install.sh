#!/usr/bin/env bash
set -euo pipefail

# Install UFW explicitly; the Debian cloud image need not include it.
apt-get install -y ufw
