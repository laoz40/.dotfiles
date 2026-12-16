#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

SHARED=(
  appearance
  fastfetch
  ghostty
  git
  herdr
  hypr
  lazygit
  node
  nvim
  pi
  rofi
  shell-scripts
  tmux
  yazi
  zed
  zsh
)

PC=(
  dms
  pc
  waywall
  wl-kbptr
)

LAPTOP=(
  dunst
  waybar
)

case "${1:-}" in
  pc)     PKGS=("${SHARED[@]}" "${PC[@]}") ;;
  laptop) PKGS=("${SHARED[@]}" "${LAPTOP[@]}") ;;
  *)
    echo "Usage: $0 <pc|laptop> [extra stow args...]" >&2
    exit 1
    ;;
esac
shift

stow -R -t "$HOME" "$@" "${PKGS[@]}"
