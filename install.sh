#!/usr/bin/env bash
#
# install.sh — install this fastfetch configuration
#
# Backs up any existing ~/.config/fastfetch/config.jsonc and config.json
# (renaming them to *.bak), then copies this repo's config.jsonc and
# logo assets into ~/.config/fastfetch/.
#
# Usage:
#   ./install.sh
#
set -euo pipefail

# Directory this script lives in (so it works no matter where it's run from)
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"

TARGET_DIR="${HOME}/.config/fastfetch"

FILES_TO_INSTALL=(
    "config.jsonc"
    "logo.png"
    "logo_color.png"
    "logo_ascii.txt"
)

echo "==> Installing fastfetch config to ${TARGET_DIR}"

mkdir -p "${TARGET_DIR}"

# Backup any existing config.jsonc / config.json
for cfg in "config.jsonc" "config.json"; do
    src="${TARGET_DIR}/${cfg}"
    if [[ -f "${src}" || -L "${src}" ]]; then
        backup="${src}.bak"
        # Avoid clobbering an existing .bak — timestamp it instead
        if [[ -e "${backup}" ]]; then
            backup="${src}.$(date +%Y%m%d-%H%M%S).bak"
        fi
        echo "  - Backing up existing ${cfg} -> $(basename "${backup}")"
        mv -- "${src}" "${backup}"
    fi
done

# Copy new files into place
for f in "${FILES_TO_INSTALL[@]}"; do
    src="${SCRIPT_DIR}/${f}"
    if [[ ! -f "${src}" ]]; then
        echo "  ! Warning: ${f} not found next to install.sh, skipping" >&2
        continue
    fi
    echo "  - Copying ${f}"
    cp -f -- "${src}" "${TARGET_DIR}/${f}"
done

echo "==> Done. Run 'fastfetch' to see your new config."
