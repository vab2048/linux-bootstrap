#!/usr/bin/env bash

# Shared UFW configuration for distribution-specific configuration scripts.
# Defines functions that reset the firewall and apply the deployment's baseline rules.
# Source this file, then call `configure_ufw` to apply the configuration.
# Sourcing this file only defines functions; it does not change the system.

# Disables UFW and resets its rules to factory defaults.
# Reset backs up existing rule files, such as user.rules and before.rules, with timestamped names.
# --force allows both commands to run without interactive confirmation.
reset_ufw() {
    sudo ufw --force disable
    sudo ufw --force reset
}

# Sets the default traffic policy and allows SSH for remote administration.
configure_ufw_rules() {
    # Apply the default policy explicitly; individual rules allow inbound services.
    sudo ufw default deny incoming
    sudo ufw default allow outgoing

    # Allow SSH before enabling the firewall so future administration sessions can connect.
    sudo ufw allow ssh
}

########
# Resets the firewall to the deployment baseline on every run.
# Existing custom rules are removed by the reset and must be reapplied separately if needed.
#
# Step 1: Disable and reset UFW to start from its factory defaults.
# Step 2: Deny incoming traffic, allow outgoing traffic and allow incoming SSH.
# Step 3: Enable UFW without interactive confirmation.
configure_ufw() {
    # Step 1: Disable and reset UFW.
    reset_ufw

    # Step 2: Apply the default traffic policy and SSH rule.
    configure_ufw_rules

    # Step 3: Enable UFW without interactive confirmation.
    sudo ufw --force enable
}
