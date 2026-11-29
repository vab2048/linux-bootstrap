#!/usr/bin/env bash
set -euo pipefail

# Reset the firewall to the deployment baseline on each run.
# Allow SSH before enabling it so remote administration remains available.
sudo ufw --force disable
sudo ufw --force reset
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh
sudo ufw --force enable
