#!/usr/bin/env bash

# Shared Docker configuration for distribution-specific configuration scripts.
# Defines functions that create the Docker group and grant the invoking user membership.
# Source this file, then call `configure_docker` to apply the configuration.
# Sourcing this file only defines functions; it does not change the system.

# Creates the Docker group if the package installation has not already created it.
ensure_docker_group() {
    if getent group docker > /dev/null; then
        echo "Group 'docker' already exists."
    else
        sudo groupadd docker
        echo "Group 'docker' created"
    fi
}

# Adds the supplied user to the Docker group without removing existing memberships.
add_user_to_docker_group() {
    local invoking_user="$1"
    local group="docker"

    # id -nG lists the user's groups; grep -qw matches docker without matching dockerroot.
    if id -nG "$invoking_user" | grep -qw "$group"; then
        echo "User '$invoking_user' is already in group '$group' - no action needed."
    else
        echo "Adding user '$invoking_user' to group '$group'..."
        # -aG appends the group without removing existing memberships.
        sudo usermod -aG "$group" "$invoking_user"
        echo "User '$invoking_user' has been added to group '$group'."
        echo "Note: You may need to log out/in or run 'newgrp $group' for this to take effect."
    fi
}

########
# Configures the invoking account to run Docker commands without sudo.
# Applies to the invoking user, such as ubuntu or admin on the official EC2 images.
# See https://docs.docker.com/engine/install/linux-postinstall
#
# Step 1: Resolve the invoking user. sudo sets SUDO_USER to the account that invoked it;
#         fall back to USER when running without sudo.
# Step 2: Ensure the Docker group exists.
# Step 3: Add the invoking user if not already a member, preserving their other groups.
#
# With a fresh shell the user can run `docker run hello-world` without sudo.
# Alternatively, `newgrp docker` starts a shell with the new group membership.
configure_docker() {
    # Step 1: Resolve the invoking user.
    local invoking_user="${SUDO_USER:-$USER}"

    # Step 2: Ensure the Docker group exists.
    ensure_docker_group

    # Step 3: Add the invoking user if not already a member.
    add_user_to_docker_group "$invoking_user"
}
