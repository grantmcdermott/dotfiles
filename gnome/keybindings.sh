#!/usr/bin/env bash
# GNOME window management mirroring Tinycast on macOS (see tinycast/README.md).
# Alt is the same physical key on both OSes with my Glove80 layout, so these
# keep the same muscle memory. GNOME defaults are kept alongside.
#
# Tiling (halves, maximize, gaps) uses the Tiling Assistant extension
# (tiling-assistant@leleat-on-github), which replaces GNOME's native tiling.
#
# Usage: ./keybindings.sh          apply
#        ./keybindings.sh --reset  restore defaults
set -euo pipefail

WM=org.gnome.desktop.wm.keybindings
TA=org.gnome.shell.extensions.tiling-assistant
TA_DIR=~/.local/share/gnome-shell/extensions/tiling-assistant@leleat-on-github
GAP=4  # px, around and between tiled windows (matches Tinycast's gap)

declare -A NATIVE=(
  [move-to-center]="['<Alt>c']"
  # External monitor sits above the laptop screen, so "next display" is up/down
  [move-to-monitor-up]="['<Alt>d', '<Super><Shift>Up']"
  [move-to-monitor-down]="['<Alt><Shift>d', '<Super><Shift>Down']"
)

declare -A TILING=(
  [tile-maximize]="['<Alt>m', '<Super>Up', '<Super>KP_5']"
  [tile-left-half]="['<Alt>h', '<Super>Left', '<Super>KP_4']"
  [tile-right-half]="['<Alt>l', '<Super>Right', '<Super>KP_6']"
  [tile-top-half]="['<Alt>k', '<Super>KP_8']"
  [tile-bottom-half]="['<Alt>j', '<Super>KP_2']"
  [window-gap]="$GAP"
  [single-screen-gap]="$GAP"
  [maximize-with-gap]="true"
  # Just tiling with gaps: no snap-assist popup or grouped resizing
  [enable-tiling-popup]="false"
  [disable-tile-groups]="true"
  [enable-raise-tile-group]="false"
)

RESET=${1:-}
[[ $RESET && $RESET != --reset ]] && { echo "usage: $0 [--reset]"; exit 1; }

set_key() {  # set_key <schema> <key> <value> [gsettings options...]
  local schema=$1 key=$2 value=$3; shift 3
  if [[ $RESET ]]; then
    gsettings "$@" reset "$schema" "$key"
  else
    gsettings "$@" set "$schema" "$key" "$value"
  fi
  printf '%-24s %s\n' "$key" "$(gsettings "$@" get "$schema" "$key")"
}

# Alt+m is owned by Tiling Assistant's maximize (with gaps)
set_key "$WM" toggle-maximized "['<Alt>F10']"
for key in "${!NATIVE[@]}"; do set_key "$WM" "$key" "${NATIVE[$key]}"; done

if [[ -d $TA_DIR ]]; then
  for key in "${!TILING[@]}"; do
    set_key "$TA" "$key" "${TILING[$key]}" --schemadir "$TA_DIR/schemas"
  done
else
  echo "Tiling Assistant not installed; skipping tiling bindings" >&2
fi
