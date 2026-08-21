#!/usr/bin/env bash
#
# install.sh — install this fastfetch configuration
#
# Lets you pick a logo style (logo / logo-colored / logo-ascii), backs up
# any existing ~/.config/fastfetch/config.jsonc and config.json (renaming
# them to *.bak), then copies the chosen style's config.jsonc + logo file
# into ~/.config/fastfetch/.
#
# Usage:
#   ./install.sh
#
set -euo pipefail

# Directory this script lives in (so it works no matter where it's run from)
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"

TARGET_DIR="${HOME}/.config/fastfetch"

# style_folder -> logo filename inside that folder
declare -A STYLE_LOGO=(
    ["logo"]="logo.png"
    ["logo-colored"]="logo_colored.png"
    ["logo-ascii"]="logo_ascii.txt"
)

echo "Which style do you want to install?"
echo "  1) logo          (plain image logo)"
echo "  2) logo-colored  (colored image logo)"
echo "  3) logo-ascii    (ASCII art logo)"
read -rp "Enter 1, 2, or 3: " choice

case "${choice}" in
    1) STYLE="logo" ;;
    2) STYLE="logo-colored" ;;
    3) STYLE="logo-ascii" ;;
    *) echo "Invalid choice: ${choice}" >&2; exit 1 ;;
esac

STYLE_DIR="${SCRIPT_DIR}/${STYLE}"
LOGO_FILE="${STYLE_LOGO[${STYLE}]}"

if [[ ! -d "${STYLE_DIR}" ]]; then
    echo "Error: expected folder not found: ${STYLE_DIR}" >&2
    exit 1
fi

echo "==> Installing '${STYLE}' style to ${TARGET_DIR}"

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

# Copy config.jsonc from the chosen style folder
if [[ -f "${STYLE_DIR}/config.jsonc" ]]; then
    echo "  - Copying config.jsonc"
    cp -f -- "${STYLE_DIR}/config.jsonc" "${TARGET_DIR}/config.jsonc"
else
    echo "  ! Warning: config.jsonc not found in ${STYLE_DIR}, skipping" >&2
fi

# Copy the logo file for the chosen style
if [[ -f "${STYLE_DIR}/${LOGO_FILE}" ]]; then
    echo "  - Copying ${LOGO_FILE}"
    cp -f -- "${STYLE_DIR}/${LOGO_FILE}" "${TARGET_DIR}/${LOGO_FILE}"
else
    echo "  ! Warning: ${LOGO_FILE} not found in ${STYLE_DIR}, skipping" >&2
fi

echo "==> Done. Run 'fastfetch' to see your new config."
