# `needrestart` is a tool that probes your system to see if either the system itself or some of its services should be
# restarted. A service needs restarting when it still uses an old library removed (and normally replaced) from disk
# by a package update.
#
# `needrestart` is a common package to be included in the "recommends" list of other packages e.g. `docker.io`,
# so it commonly ends up being installed transitively on the machine. It adds an APT hook that checks
# for affected services after package changes and by default will prompt the user with a dialog to confirm the
# restart of those affected services.
#
# We want to run our scripts without needing any responses to prompts, and so we add a configuration setting
# to have `needrestart` just automatically restart those services rather than prompt us with the dialog to confirm.
#
# Note:
# - Debian does not ship with `needrestart` automatically installed but Ubuntu does, and since 24.04 it has configured
#   its default `needrestart` behaviour to do the same thing - just automatically restart without a dialog prompt.
#   - See "Canonical: needrestart changes in Ubuntu 24.04: service restarts"
#     https://discourse.ubuntu.com/t/needrestart-changes-in-ubuntu-24-04-service-restarts/44671/1

configure_needrestart() {
    # `needrestart` reads all files in `/etc/needrestart/conf.d` by default, so we create a single file
    # with our one config setting in it. Doing this means we can freely overwrite that file each
    # time this script is called and retain idempotency.

    # Set `needrestart's` restart mode to 'a' (automatic) before installing packages so it
    # restarts affected services without asking.
    sudo mkdir -p /etc/needrestart/conf.d
    printf '%s\n' "\$nrconf{restart} = 'a';" |
        sudo tee /etc/needrestart/conf.d/linux-bootstrap.conf
}
