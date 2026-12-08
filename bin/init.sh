#!/usr/bin/env bash
set -euo pipefail

# Note: `set -x` is intentionally not added as an option here to avoid double echo'ing commands in sourced scripts.
# Any "shellcheck" directive is to pacify the shellcheck linter.

initialize() {
    # REPO_ROOT is where we expect this repo to be cloned to on the linux machine.
    # We export it so that any child Bash processes we spawn can see it too.
    export REPO_ROOT=/opt/vab2048/linux-bootstrap
    REPO_BIN_DIR="$REPO_ROOT/bin"
    REPO_UTILS_DIR="$REPO_BIN_DIR/utils"
    DETECT_DISTRIBUTION_SCRIPT="$REPO_UTILS_DIR/detect-distribution.sh"
    MODULE_FUNCTIONS_SCRIPT="$REPO_UTILS_DIR/module-functions.sh"

    source "$DETECT_DISTRIBUTION_SCRIPT"
    detect_distribution

    source "$MODULE_FUNCTIONS_SCRIPT"
}

# Performs initialization steps specific to the detected Linux distribution.
initialize_specific_distribution() {
    case "$DISTRO_ID" in
        debian)
            source "$REPO_ROOT/distro/debian/initialize.sh"
            ;;
    esac
}

install_packages() {
    banner "Installing packages"

    # Update all package repositories before doing anything else
    banner "apt-get update"
    apt-get update

    # Install each....

    banner "Installing common utility packages"
    run_module_script utils install
    banner "util packages installation complete"

    banner "Installing emacs"
    run_module_script emacs install
    banner "emacs installation complete"

    banner "Installing docker"
    run_module_script docker install
    banner "docker installation complete"

    banner "Installing tailscale"
    run_module_script tailscale install
    banner "tailscale installation complete. to start it run 'sudo tailscale up' and follow the url to login"

    banner "Installing ufw"
    run_module_script ufw install
    banner "ufw installation complete"

    banner "Package installation complete"
}

configure_packages() {
    banner "Configuring packages"

    # Configure each relevant feature
    banner "Configure docker"
    run_module_script docker configure
    banner "docker configuration complete"

    banner "Configure ufw"
    run_module_script ufw configure
    banner "ufw configuration complete"
}

# Configures the machine in the following steps:
#
# Step 1: Initialize the deployment.
# Establishes repository paths, detects and validates the Linux distribution,
# and loads shared module functions.
#
# Step 1a: Perform distribution-specific initialization.
# Applies initialization settings for the detected Linux distribution.
#
# Step 2: Install packages.
# Refreshes package indexes and installs utilities, Emacs, Docker, Tailscale
# and UFW through the detected distribution's module scripts.
#
# Step 3: Configure packages.
# Configures Docker user access and UFW firewall rules.
#
# Runs the phases in order. An unhandled failure stops execution before
# subsequent phases begin.
main() {
    # This script must be run as root, fail if not.
    if (( EUID != 0 )); then
        echo "Run this script as root: sudo ./bin/init.sh" >&2
        exit 1
    fi

    # Step 1: Initialize the deployment.
    initialize

    # Step 1a: Perform distribution-specific initialization.
    initialize_specific_distribution

    # Step 2: Install packages.
    install_packages

    # Step 3: Configure packages.
    configure_packages
}

main "$@"
