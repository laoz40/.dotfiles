#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

SHARED=(
  appearance
  dms
  fastfetch
  ghostty
  git
  herdr
  hex
  hypr
  lazygit
  metapac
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
  pc
  waywall
)

LAPTOP=(
  laptop
)

case "${1:-}" in
  pc)     PKGS=("${SHARED[@]}" "${PC[@]}") ;;
  laptop)
    python3 scripts/generate-laptop-dms.py
    PKGS=("${SHARED[@]}" "${LAPTOP[@]}")
    ;;
  *)
    echo "Usage: $0 <pc|laptop> [extra stow args...]" >&2
    exit 1
    ;;
esac
shift

stow -R -t "$HOME" "$@" "${PKGS[@]}"
