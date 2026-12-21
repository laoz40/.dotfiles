#!/usr/bin/env bash
set -euo pipefail

STATE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}"
STATE_FILE="$STATE_DIR/hyprland-profile"
THEME_DIR="$STATE_DIR/dotfiles-theme"
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/.dotfiles}"
mkdir -p "$STATE_DIR" "$THEME_DIR"

# Make sure `dms` and our scripts are reachable when invoked from a keybind.
export PATH="$HOME/.local/bin:/usr/local/bin:/usr/bin:$PATH"

case "${1:-}" in
  main|rounded) next=rounded; dms_profile=Rounded ;;
  minimal) next=minimal; dms_profile=Minimal ;;
  sharp) next=sharp; dms_profile=Sharp ;;
  laptop) next=laptop; dms_profile=Laptop ;;
  *) printf 'Usage: %s {rounded|minimal|sharp|laptop}\n' "$0" >&2; exit 1 ;;
esac

if ! result=$(dms ipc call config-profile apply "$dms_profile") || [[ "$result" != SUCCESS:* ]]; then
  printf '%s\n' "$result" >&2
  notify-send "DMS profile switch failed" "$result" 2>/dev/null || true
  exit 1
fi

printf '%s\n' "$next" > "$STATE_FILE"

# Sharp and Rounded share the same Rofi and Ghostty themes.
app_theme=main
case "$next" in
  minimal|laptop) app_theme=minimal ;;
esac
ln -sfn "$DOTFILES_DIR/rofi/.config/rofi/themes/$app_theme.rasi" "$THEME_DIR/rofi-config.rasi"
ln -sfn "$DOTFILES_DIR/ghostty/.config/ghostty/themes/$app_theme.conf" "$THEME_DIR/ghostty-theme.conf"

hyprctl reload

pkill -USR2 -x ghostty 2>/dev/null || true

notify-send "Hyprland profile" "$next" -t 2500 2>/dev/null || true
