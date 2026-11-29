#!/usr/bin/env bash
set -euo pipefail

# Use Debian packages for the Docker engine, CLI and Compose v2 plugin.
# Debian 13 names the Compose v2 package docker-compose.
sudo apt-get install -y docker.io docker-cli docker-compose
sudo systemctl enable --now docker
