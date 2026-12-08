# Configures Debian's needrestart to restart affected services automatically without a dialog.
# Ubuntu 24.04 and later already enable automatic restarts through their APT hook;
# this helper applies an explicit restart setting on Debian instead.
# Sourcing this file only defines configure_needrestart; calling it persists the setting.
#
# Canonical explains why installing an updated library alone is insufficient:
# "As long as there are services using the outdated library, they are still vulnerable."
#
# Links:
# - Canonical: needrestart changes in Ubuntu 24.04: service restarts
#   https://discourse.ubuntu.com/t/needrestart-changes-in-ubuntu-24-04-service-restarts/44671/1

configure_needrestart() {
    # Debian defaults to interactive restart selection. When a terminal is attached and
    # services need restarting, it displays a "Daemons using outdated libraries" dialog
    # and waits for someone to select services and press OK.
    # apt-get -y only answers APT's own confirmation prompts; it does not answer this dialog.
    #
    # needrestart detects running services that still use old libraries after a package
    # installation replaces those libraries on disk. Restarting a service makes it load
    # the installed versions. On Debian, our Docker installation pulls in needrestart
    # as a recommended package, along with an APT hook that runs it after package changes.
    #
    #
    # Set needrestart's restart mode to 'a' (automatic) before installing packages so it
    # restarts affected services without asking. Write a configuration file because our
    # installers use sudo, which normally filters out the NEEDRESTART_MODE environment
    # variable. The setting persists for future package installations too. Creating the
    # directory here also allows us to configure needrestart before Docker installs it.
    sudo mkdir -p /etc/needrestart/conf.d
    printf '%s\n' "\$nrconf{restart} = 'a';" |
        sudo tee /etc/needrestart/conf.d/linux-bootstrap.conf >/dev/null
}
