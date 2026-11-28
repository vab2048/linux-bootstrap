# Prerequisites for sourcing this file:
# - $REPO_ROOT must be set (to the repository's absolute path)
# - $DISTRO_ID must be set (to the detected distribution ID)
# Both variables must be exported so module scripts can inherit them.
# Fail immediately if either value is unset or empty.
: "${REPO_ROOT:?REPO_ROOT must be set before sourcing bin/utils/module-functions.sh}"
: "${DISTRO_ID:?DISTRO_ID must be set before sourcing bin/utils/module-functions.sh}"

########
# Runs a module's installation or configuration script for the detected distribution.
#
# Usage: run_module_script <feature> <action> [script-version]
#    - $1 - <feature> - the module directory name, e.g. "docker".
#    - $2 - <action> - either "install" or "configure".
#    - $3 - <script-version> - optional implementation version.
#      Defaults to VERSION_ID when omitted. An explicit version allows delegation
#      to another release of the same distribution.
#
# Selects $REPO_ROOT/module/<feature>/$DISTRO_ID/v<script-version>-<action>.sh.
# Exits with an error if the selected script is missing.
#
# Runs the script in a child Bash process, using sudo when necessary.
# Passes REPO_ROOT and DISTRO_ID to the elevated process so delegated scripts
# can locate the repository and retain the detected distribution.
run_module_script() {
    if [[ "$#" -lt 2 || "$#" -gt 3 ]]; then
        echo "Usage: run_module_script <feature> <install|configure> [script-version]"
        return 1
    fi

    local feature="$1"
    local action="$2"
    local script_version="${3:-$VERSION_ID}"

    case "$action" in
        install|configure)
            ;;
        *)
            echo "Invalid action: $action. Expected 'install' or 'configure'." >&2
            return 1
            ;;
    esac

    local file_name="v$script_version-$action.sh"
    local script="$REPO_ROOT/module/$feature/$DISTRO_ID/$file_name"

    if [[ ! -f "$script" ]]; then
        echo "No script for $feature on $DISTRO_ID: $file_name" >&2
        exit 1
    fi

    echo "==> running '$action' $feature for $DISTRO_ID: $file_name"
    # If invoked without elevation, elevate the module script here (avoid nested sudo).
    if (( EUID == 0 )); then
        bash "$script"
    else
        # sudo normally resets the environment. env adds module context to the elevated
        # command's environment without preserving unrelated caller variables.
        sudo env REPO_ROOT="$REPO_ROOT" DISTRO_ID="$DISTRO_ID" bash "$script"
    fi
}

########
# banner <text>:
#    - Print a simple banner with a border above and below.
#    - The border marches the length of the test
#    - e.g. `banner "Deploy Complete"`:
#            ####################
#            ## Deploy Complete #
#            #####################
banner() {
    if [ "$#" -ne 1 ]; then
        echo "Usage: banner <text>"
        return 1
    fi

    local text="$1"
    local len=${#text}
    local border

    border=$(printf '%*s' "$((len + 4))" '' | tr ' ' '#')

    echo "$border"
    echo "# $text"
    echo "$border"
}
