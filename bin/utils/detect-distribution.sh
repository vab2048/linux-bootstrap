# Defines detect_distribution. Sourcing this file does not perform detection.
# Reads /etc/os-release for ID and VERSION_ID, exports ID as DISTRO_ID,
# and returns an error if the distribution is unsupported.
detect_distribution() {
    source /etc/os-release
    export DISTRO_ID="${ID:-unknown}"
    case "$DISTRO_ID" in
        ubuntu)
            # Example /etc/os-release values for Ubuntu 24.04:
            # PRETTY_NAME="Ubuntu 24.04.5 LTS"         ; NAME="Ubuntu"      ; ID=ubuntu
            # VERSION="24.04.5 LTS (Noble Numbat)"     ; VERSION_ID="24.04" ; VERSION_CODENAME=noble    ; UBUNTU_CODENAME=noble
            #
            # Example /etc/os-release values for Ubuntu 26.04:
            # PRETTY_NAME="Ubuntu 26.04.1 LTS"         ; NAME="Ubuntu"      ; ID=ubuntu
            # VERSION="26.04.1 LTS (Resolute Raccoon)" ; VERSION_ID="26.04" ; VERSION_CODENAME=resolute ; UBUNTU_CODENAME=resolute
            ;;
        debian)
            # Example /etc/os-release values for Debian 13:
            # PRETTY_NAME="Debian GNU/Linux 13 (trixie)" ; NAME="Debian GNU/Linux" ; ID=debian
            # VERSION="13 (trixie)"                     ; VERSION_ID="13"         ; VERSION_CODENAME=trixie ; DEBIAN_VERSION_FULL=13.8
            if [[ "${VERSION_ID:-}" != 13 ]]; then
                echo "Unsupported Debian release: ${VERSION_ID:-unknown}." >&2
                return 1
            fi
            ;;
        *)
            echo "Unsupported distribution: $DISTRO_ID." >&2
            return 1
            ;;
    esac
    ########
}
