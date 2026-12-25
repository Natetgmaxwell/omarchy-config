#!/usr/bin/env bash
# Restore Nateterrence's Omarchy configuration onto an Omarchy 4.x install.
#
#   ./install.sh            copy configs, plugins, theme, enable services
#   ./install.sh --dry-run  print what would be touched, change nothing
#
# This OVERWRITES existing files under ~/.config and ~/.local/bin that this
# repo owns. Back up anything you care about first.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OMARCHY_PLUGINS="$HOME/.config/omarchy/plugins"
THEME_NAME="sumi"
THEME_URL="https://github.com/HANCORE-linux/omarchy-sumi-theme"
DRY=0
[[ "${1:-}" == "--dry-run" ]] && DRY=1

run() {
  if ((DRY)); then printf '  would run: %s\n' "$*"; else "$@"; fi
}

say() { printf '\n==> %s\n' "$*"; }

command -v omarchy >/dev/null || { echo "omarchy not found in PATH" >&2; exit 1; }
command -v jq >/dev/null || { echo "jq is required" >&2; exit 1; }

if ((!DRY)); then
  for bin in pw-cli pactl parec avahi-browse; do
    command -v "$bin" >/dev/null || echo "warning: $bin missing (needed by the HomePod bridge)" >&2
  done
  [[ -x "$HOME/.local/bin/cliairplay" ]] ||
    echo "warning: ~/.local/bin/cliairplay is not included in this repo; the HomePod bridge needs it" >&2
fi

# 1. Config files and user scripts ------------------------------------------
say "Copying home/ into $HOME"
if ((DRY)); then
  (cd "$REPO/home" && find . -type f | sed 's|^\./|  |' | sort)
else
  cp -a "$REPO/home/." "$HOME/"
fi

say "Binding Ctrl+Shift+C in Chromium to copy the focused X link"
run "$HOME/.local/bin/omarchy-chromium-bind-x-copy-link"

# 2. Local plugins -----------------------------------------------------------
say "Installing local plugins"
run mkdir -p "$OMARCHY_PLUGINS"
run cp -a "$REPO/plugins/local/." "$OMARCHY_PLUGINS/"

# 3. Third-party plugins -----------------------------------------------------
say "Installing third-party plugins"
while read -r id url state; do
  [[ -z "${id:-}" || "$id" == \#* ]] && continue
  grep -q . <<<"$url" || continue
  if omarchy plugin list --json 2>/dev/null | jq -e --arg id "$id" 'any(.[]; .id == $id)' >/dev/null; then
    if [[ "${state:-}" == "disabled" ]]; then
      echo "  installed, left disabled: $id"
    elif omarchy plugin list --json 2>/dev/null | jq -e --arg id "$id" 'any(.[]; .id == $id and .enabled)' >/dev/null; then
      echo "  already enabled: $id"
    else
      run omarchy plugin enable "$id"
    fi
  elif [[ "${state:-}" == "disabled" ]]; then
    run omarchy plugin add "$url" --yes
  else
    run omarchy plugin add "$url" --enable --yes
  fi
done < "$REPO/plugins/plugins.txt"

# 4. Local patch: omacast stays visible when the monitor layout changes ------
OMACAST="$OMARCHY_PLUGINS/typecraft.omacast"
if [[ -d "$OMACAST/.git" ]] && ! git -C "$OMACAST" apply --reverse --check "$REPO/plugins/typecraft.omacast.patch" 2>/dev/null; then
  say "Applying omacast monitor-change patch"
  run git -C "$OMACAST" apply "$REPO/plugins/typecraft.omacast.patch"
fi

# 5. Theme -------------------------------------------------------------------
say "Installing the $THEME_NAME theme and its local shell.toml override"
if [[ ! -d "$HOME/.config/omarchy/themes/$THEME_NAME" ]]; then
  run omarchy theme install "$THEME_URL"
fi
run cp -a "$REPO/themes/$THEME_NAME/shell.toml" "$HOME/.config/omarchy/themes/$THEME_NAME/shell.toml"
run omarchy theme set "$THEME_NAME"

# 6. User services -----------------------------------------------------------
say "Reloading audio and enabling user services"
run omarchy restart audio
run systemctl --user daemon-reload
run systemctl --user enable --now airplay-office-bridge.service
run systemctl --user enable bt-reconnect.service voxtype.service voxtype-learn.service

cat <<'EOF'

Done.

Not handled by this script (install separately if wanted):
  * ~/.local/bin/cliairplay          - AirPlay 2 CLI used by the HomePod bridge (aarch64 binary, v0.5.9)
  * voxtype / librepods binaries     - dictation and AirPods daemons
  * TLauncher scripts                - see github.com/Natetgmaxwell/tlauncher-omarchy
  * plugins provided by apps         - flux (fluxd), superwhisper.panel (/opt/superwhisper)
  * the sumi theme's backgrounds     - installed by `omarchy theme install` above
EOF
