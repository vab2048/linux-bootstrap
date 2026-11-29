#!/usr/bin/env bash
set -euo pipefail

# Install the terminal-only Emacs package. Debian 13 does not recommend mailutils (unlike Ubuntu) so we
# can just install emacs-nox directly.
sudo apt-get install -y emacs-nox
