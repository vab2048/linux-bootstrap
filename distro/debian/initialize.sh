# Coordinates Debian-specific setup needed for our deployment scripts to run reliably.
# Sourcing this script runs the initialization. Each step must be idempotent so repeated
# deployments leave the machine in the same desired state.

source "$REPO_ROOT/distro/debian/config-scripts/configure_needrestart.sh"

# Applies Debian-specific initialization settings.
initialize_debian() {
    configure_needrestart
}

initialize_debian
