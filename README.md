# Leo's configuration files for Linux (arch btw)

Everything uses my custom blue and gold colorscheme, based off my keycaps.

![Preview](./.previews/terminal.webp)

<div align="center">
  <img src="./.previews/rofi.webp" width="32%" />
  <img src="./.previews/programs.webp" width="32%" />
  <img src="./.previews/hyprlock.webp" width="32%" />
</div>

---

> Everything below here is for my convenience if I need to install again.

## Setup

Clone the dotfiles:

```bash
git clone https://github.com/laoz40/.dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

Install packages declaratively with [metapac](https://github.com/ripytide/metapac) using the groups in [`metapac/.config/metapac/groups/`](./metapac/.config/metapac/groups/):

```bash
metapac sync
```

Link the dotfiles into `$HOME` with GNU Stow:

```bash
./stow.sh pc
# or
./stow.sh laptop
```

Switch the Hyprland visual profile with `Ctrl+Super+1` (main), `Ctrl+Super+2` (minimal), or `Ctrl+Super+3` (sharp).

## Packages

All packages are declared in [`metapac/.config/metapac/groups/`](./metapac/.config/metapac/groups/) (notes for specific packages live as comments inside those files):

- [`base.toml`](./metapac/.config/metapac/groups/base.toml) — Core desktop apps & Flatpaks (Ghostty, Zen Browser, Yazi, Obsidian, Vesktop, Spotify, etc.)
- [`dev.toml`](./metapac/.config/metapac/groups/dev.toml) — Editors, git tools, runtimes & CLIs (Neovim, Lazygit, Bun, pnpm, Pi, etc.)
- [`hyprland.toml`](./metapac/.config/metapac/groups/hyprland.toml) — Hyprland, Rofi, screenshot/OCR, clipboard, and desktop utilities
- [`system.toml`](./metapac/.config/metapac/groups/system.toml) — Audio, Bluetooth, fonts, themes, Zsh plugins, and system tools
- [`gaming.toml`](./metapac/.config/metapac/groups/gaming.toml) — Gaming & Minecraft/Waywall tools
- [`pc.toml`](./metapac/.config/metapac/groups/pc.toml) — Desktop-only packages (DMS, NVIDIA/CUDA, etc.)
- [`laptop.toml`](./metapac/.config/metapac/groups/laptop.toml) — Laptop-only packages (Waybar, Dunst, power tools)

Manual / optional extras:
- [Betterfox](https://github.com/yokoffing/BetterFox) for Zen Browser
- [TPM](https://github.com/tmux-plugins/tpm) for tmux plugins

## Enable stuff:

ly Display Manager (Login screen):

```
sudo systemctl enable ly@tty1.service
systemctl disable getty@tty1.service
```

Networking and Bluetooth:

```
sudo systemctl enable --now NetworkManager
sudo systemctl enable --now bluetooth
```

TLP for laptop:

```
sudo systemctl enable tlp.service
```

tmux:

```
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Timeshift + grub-btrfs:

```
sudo /etc/grub.d/41_snapshots-btrfs
grub-mkconfig -o /boot/grub/grub.cfg
sudo systemctl start grub-btrfsd
sudo systemctl enable grub-btrfsd
sudo systemctl edit --full grub-btrfsd
sudo systemctl restart grub-btrfsd
```

## Shell scripts:

| Script | What it does |
| --- | --- |
| `herdr-sessionizer.sh` | Pick a folder with fzf and focus or create a Herdr workspace for it. |
| `hypr-profile-toggle.sh` | Switch Hyprland and desktop appearance profiles; accepts `main`, `minimal`, or `sharp`. |
| `laptop-keep-awake` | Inhibit sleep/idle on the laptop via `laptop-keep-awake.service`. |
| `launch-zen-with-mouse-buttons.py` | Open Zen Browser when left, right, and middle mouse buttons are held together. |
| `ocr-screenshot.sh` | Select a screen region, OCR it with Tesseract, and copy the text to the clipboard. From [Screen-Text-Reader](https://github.com/TheBrightSoul/Screen-Text-Reader). |
| `privacy_dots.sh` | Report microphone, camera, location, and screen-share status for privacy indicators. From [privacy-dots](https://github.com/alvaniss/privacy-dots). |
| `ram-alert.sh` | Monitor RAM usage and send alerts or Waybar JSON when usage is high. |
| `rofi_cliphist.sh` | Browse, copy, delete, or clear cliphist clipboard entries with Rofi. |
| `rofi_define.sh` | Look up a word definition from a Rofi prompt and show it in a notification. |
| `rofi_power_menu.sh` | Show a Rofi power menu for shutdown, reboot, sleep, and lock. |
| `rofi-process-killer.sh` | Pick and kill a running process with Rofi. |
| `rofi_wallpaper.sh` | Pick or randomize a wallpaper and set it with hyprpaper. |
| `rofi_waybar_timer` | Start, pause, cancel, or snooze a timer shown in Waybar. |
| `start-dev-server.sh` | Detect a JS project package manager and start its dev server, with Herdr/tmux splits for Convex. |
| `system-cleanup.sh` | Run routine Arch/cache cleanup. |
| `t3code-wt-switcher.sh` | Pick and cd into a t3 worktree for the current git project. |
| `tmux_sessionizer.sh` | Pick a folder with fzf and switch to or create a tmux session for it. From [tmux-sessionizer](https://github.com/ThePrimeagen/.dotfiles/blob/master/bin/.local/scripts/tmux-sessionizer). |
| `toggle_mic.sh` | Toggle the default microphone mute state and output Waybar status JSON. |
| `waybar_workspace_windows.sh` | Show open windows for the active Hyprland workspace in Waybar. |
| `wifi-menu` | Open `networkmanager_dmenu` via Rofi for Wi-Fi selection. |
| `wtc.sh` | Create/manage git worktrees. |
