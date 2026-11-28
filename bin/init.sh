#!/usr/bin/env bash
set -euo pipefail

# Note: `set -x` is intentionally not added as an option here to avoid double echo'ing commands in sourced scripts.

#######################################################################################################################
# Initialize our Ubuntu machine.
# - Our "main" script.
# - Has 2 phases:
#   1. Install all packages
#   2. Configure relevant packages.
#######################################################################################################################

##############
# Step 1 - Define global variables
#
# Where we expect this repo to be cloned to.
# Module scripts run in child Bash processes. Export REPO_ROOT so compatibility
# wrappers can locate bin/utils/module-functions.sh and delegate through run_module_script.
export REPO_ROOT=/opt/vab2048/linux-bootstrap
REPO_BIN_DIR="$REPO_ROOT/bin"
REPO_UTILS_DIR="$REPO_BIN_DIR/utils"
PACKAGE_INSTALL_SCRIPT="$REPO_UTILS_DIR/package-install.sh"
PACKAGE_CONFIGURE_SCRIPT="$REPO_UTILS_DIR/package-configure.sh"
DETECT_DISTRIBUTION_SCRIPT="$REPO_UTILS_DIR/detect-distribution.sh"
MODULE_FUNCTIONS_SCRIPT="$REPO_UTILS_DIR/module-functions.sh"

# "shellcheck" directives are to pacify the shellcheck linter.

# shellcheck source=/opt/vab2048/linux-bootstrap/bin/utils/detect-distribution.sh
source $DETECT_DISTRIBUTION_SCRIPT
# shellcheck source=/opt/vab2048/linux-bootstrap/bin/utils/module-functions.sh
source $MODULE_FUNCTIONS_SCRIPT

##############
# Step 2 - Install relevant packages

# shellcheck source=/opt/vab2048/linux-bootstrap/bin/utils/package-install.sh
source $PACKAGE_INSTALL_SCRIPT

##############
# Step 3 - Configure the machine

# shellcheck source=/opt/vab2048/linux-bootstrap/bin/utils/package-configure.sh
source $PACKAGE_CONFIGURE_SCRIPT
