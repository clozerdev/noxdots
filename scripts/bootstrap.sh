#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

log() {
    printf '\033[1;34m[INFO]\033[0m %s\n' "$*"
}

error() {
    printf '\033[1;31m[ERROR]\033[0m %s\n' "$*" >&2
    exit 1
}

install_packages() {
    local file="$1"
    local packages=()

    [[ -f "$file" ]] || error "Package list not found: $file"

    mapfile -t packages < <(
        sed -E '
            s/#.*$//
            s/^[[:space:]]+//
            s/[[:space:]]+$//
            /^[[:space:]]*$/d
        ' "$file"
    )

    if (( ${#packages[@]} > 0 )); then
        sudo zypper install "${packages[@]}"
    fi
}

# Environment checks
[[ $EUID -ne 0 ]] || error "Do not run this script as root."
[[ -f /etc/os-release ]] || error "Cannot identify operating system."

source /etc/os-release

[[ "${ID:-}" == "opensuse-tumbleweed" ]] \
    || error "This script requires openSUSE Tumbleweed."

command -v zypper >/dev/null \
    || error "Zypper is not available."

# Refresh repositories
log "Refreshing repositories..."
sudo zypper refresh

# Desktop packages
log "Installing desktop packages..."
install_packages "$ROOT_DIR/packages/desktop.txt"

# Optional laptop packages
read -r -p "Install laptop power management packages? [y/N] " answer

if [[ "$answer" =~ ^[Yy]$ ]]; then
    log "Installing laptop packages..."
    install_packages "$ROOT_DIR/packages/laptop.txt"
fi

# Finish
log "Package installation complete."

printf '\n'
printf 'Next steps:\n'
printf '  1. Install the required fonts.\n'
printf '  2. Review and apply the dotfiles using Chezmoi.\n'
printf '  3. Configure GNOME Keyring if required.\n'
printf '  4. Configure TLP if required.\n'
printf '  5. Start Hyprland.\n'
