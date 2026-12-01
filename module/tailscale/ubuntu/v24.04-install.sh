#!/usr/bin/env bash
set -euo pipefail

#######################################################################################################################
# Install tailscale
# We just source the full install script.
#######################################################################################################################
source "$REPO_ROOT/module/tailscale/.assets/install.sh"
