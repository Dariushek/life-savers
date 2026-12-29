#!/bin/bash
# Fix the monitor resolution each time the screen is unlocked. Needs fix-resolution-on-wake.sh.
# Usage: watch-screenlock.sh   (runs until stopped, started at login)
FIX="$HOME/.local/bin/fix-resolution-on-wake.sh"

command -v dbus-monitor >/dev/null || { echo "missing: dbus-monitor" >&2; exit 1; }
[[ -x $FIX ]] || { echo "missing: $FIX, run ./install fix-resolution-on-wake.sh in life-savers" >&2; exit 1; }

dbus-monitor --session "type='signal',interface='org.freedesktop.ScreenSaver'" |
while read -r x; do
    case "$x" in
        *"boolean false"*)
            # Screen unlocked
            sleep 1
            "$FIX"
            ;;
    esac
done
