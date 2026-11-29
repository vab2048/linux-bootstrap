#!/usr/bin/env bash
set -euo pipefail

# Use the shared upstream installer, which selects the Debian Trixie repository.
# Installation does not authenticate the machine; run sudo tailscale up separately.
source "$REPO_ROOT/module/tailscale/.assets/install.sh"
