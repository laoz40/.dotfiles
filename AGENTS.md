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

Both machines use DMS. The laptop package supplies DMS idle settings and Minimal styling. Desktop-only launchers live in `pc/`, alongside `waywall/` for the PC. Retired desktop configs live in `.other/`. Stow links the active configs into the home directory.

When asked to add or back up anything from the home directory in this repo, put it in a Stow package that mirrors its intended path under `$HOME`. This applies to configs, scripts, assets, and application data such as vocabularies. Make sure the package is registered in `stow.sh` for the applicable profiles and verify the Stow link.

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
