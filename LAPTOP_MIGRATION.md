# Laptop (`archbtw`) Migration Prompt

Copy/paste this into an agent session on your laptop:

```text
We are migrating this laptop (archbtw) off Nix + Home Manager onto metapac + GNU Stow, matching the migration already done on my PC in `~/.dotfiles`.

Current state:
- This laptop is still on the old dotfiles with Nix + Home Manager installed, and `~/.dotfiles` is not pulled to the latest `master` yet.
- The old Home Manager config (`flake.nix`, `home.nix`, `.modules/laptop.nix`) was removed in commit `5ec1e81`, so you can inspect `git show 5ec1e81~1:.modules/laptop.nix` and `git show 5ec1e81~1:home.nix` after pulling if you need to see what Home Manager managed here.

Before making any changes, run your plan by me. Follow this order:
1. Pull `~/.dotfiles` (check `git status` first so we don't clobber local edits).
2. Audit what this laptop currently uses from Home Manager/Nix vs native Arch packages (pay attention to Waybar, Dunst, TLP/power management, brightnessctl, Wi-Fi/Bluetooth, and Intel Iris Xe graphics).
3. Configure `~/.config/metapac/` to use `~/.dotfiles/metapac/groups/` with the laptop's enabled groups (including `laptop.toml`, excluding `pc.toml` and `gaming.toml` unless needed), and run `metapac sync` while Home Manager is still active.
4. Dry-run `~/.dotfiles/stow.sh laptop -n -v` first, back up any conflicting Home Manager links/files, preserve live app data (like Pi auth/sessions), and then run `~/.dotfiles/stow.sh laptop`.
5. Have me log out and back in to verify Hyprland, Waybar, Dunst, Wi-Fi, audio, brightness, suspend/resume, and shell tools all resolve to native Arch binaries without Nix on `PATH`.
6. Once verified, uninstall Home Manager and Nix (daemon, `/nix`, `/etc/nix`, `nixbld*` users/group, `/etc` shell hooks, and `~/.nix-*` / `~/.cache/nix` / `~/.config/nix` / `~/.local/state/nix`).
```
