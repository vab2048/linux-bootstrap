# Defines detect_distribution. Sourcing this file does not perform detection.
# Reads /etc/os-release for ID and VERSION_ID, exports ID as DISTRO_ID,
# and returns an error if the distribution is unsupported.
detect_distribution() {
    source /etc/os-release
    export DISTRO_ID="${ID:-unknown}"
    case "$DISTRO_ID" in
        ubuntu)
            # Supported by the current module scripts.
            ;;
        *)
            echo "Unsupported distribution: $DISTRO_ID." >&2
            return 1
            ;;
    esac
    ########
}
