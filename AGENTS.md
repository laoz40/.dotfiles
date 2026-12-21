# dotfiles

The user had 2 different devices sharing the same dotfiles:

### PC

OS: Arch Linux
GPU: NVIDIA 3070

### Laptop

OS: Arch Linux
GPU: Intel Iris Xe Graphics (Integrated)

## Packages & Dotfiles (metapac + GNU Stow)

Packages are managed declaratively with **metapac** (`metapac/.config/metapac/groups/*.toml` and `metapac/.config/metapac/config.toml`).
Dotfiles are symlinked into `$HOME` with **GNU Stow** via `./stow.sh`:

```bash
# Sync packages
metapac sync

# Link dotfiles
~/.dotfiles/stow.sh pc
# or
~/.dotfiles/stow.sh laptop
```

Desktop-only launchers live in `pc/`, alongside `waywall/` for the PC. Retired desktop configs live in `.other/`. Stow links the active configs into the home directory.

When asked to add or back up anything from the home directory in this repo, put it in a Stow package that mirrors its intended path under `$HOME`. This applies to configs, scripts, assets, and application data such as vocabularies. Make sure the package is registered in `stow.sh` for the applicable profiles and verify the Stow link.

## DMS

Both machines use `dms/.config/dms/settings.json` as the source for the bar and Control Center layouts. DMS replaces widget lists as a unit, so laptop overrides need complete lists at runtime.

`./stow.sh laptop` runs `scripts/generate-laptop-dms.py` before Stow. The generator reads the shared layout and `scripts/dms-laptop-profile.json`, then writes the laptop Control Center and bar overrides and the Minimal, Rounded, and Sharp DMS profiles under `laptop/.config/dms/`. It adds Bluetooth beside Tailscale, puts the Primary-colored battery at the far right, and removes the desktop GPU widget. Minimal is the fallback. The profile shortcuts save the current selection in `${XDG_CACHE_HOME:-$HOME/.cache}/hyprland-profile`.

Make shared layout edits in `settings.json` and laptop-only layout edits in the generator. Keep the generated files ignored by Git. DMS can save UI edits to those files, and the next laptop Stow run regenerates them. Preserve any requested UI changes by incorporating them into the shared layout or generator before running Stow. Laptop idle settings are maintained separately in `laptop/.config/dms/config.d/idle.json`.

## Neovim

Using nvim 0.12+, which has native plugin manager vim.pack()

Remove plugins with command `lua vim.pack.del({"plugin.nvim"})`
This removes it from lock file. Simply deleting the vim.pack code in the config will not remove the plugins.

## Hyprland

Hyprland is using the new lua syntax. Hyprlang syntax for configs and commands is deprecated.

## Herdr

Herdr is a terminal multiplexer. It is essentially a tmux wrapper with AI agent session panel.

## Profiles

There are different theme configs that can be switched between, see hyprland `visuals.lua`.
Minimal theme is adjustments to ghostty, hyprland, rofi, etc to reduce the transparency, blur, gaps and animations.
