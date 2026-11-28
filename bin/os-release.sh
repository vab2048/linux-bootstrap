# This single command is kept here so that commentary on it is centralized.
########
# Source /etc/os-release to get a number of env vars. For noble (24.04), version related env vars included:
# PRETTY_NAME="Ubuntu 24.04.4 LTS"       ;   NAME="Ubuntu"           ; VERSION_ID="24.04"            ;
# VERSION="24.04.4 LTS (Noble Numbat)"   ;   VERSION_CODENAME=noble  ; UBUNTU_CODENAME=noble         ;
source /etc/os-release
export DISTRO_ID="${ID:-unknown}"
case "$DISTRO_ID" in
    ubuntu)
        # Supported by the current module scripts.
        ;;
    *)
        echo "Unsupported distribution: $DISTRO_ID." >&2
        exit 1
        ;;
esac
########
