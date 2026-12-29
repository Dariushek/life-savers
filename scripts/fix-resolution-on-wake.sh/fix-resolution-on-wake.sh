#!/bin/bash
# Set the monitor back to its resolution and refresh rate (KDE).
# Usage: fix-resolution-on-wake.sh
set -euo pipefail

CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/fix-resolution-on-wake.sh/config"
# shellcheck disable=SC1090
[[ -f $CONFIG ]] && source "$CONFIG"
hint="not set, run ./install fix-resolution-on-wake.sh in life-savers"

command -v kscreen-doctor >/dev/null || { echo "missing: kscreen-doctor" >&2; exit 1; }
kscreen-doctor "output.${MONITOR:?$hint}.mode.${MONITOR_MODE:?$hint}"
