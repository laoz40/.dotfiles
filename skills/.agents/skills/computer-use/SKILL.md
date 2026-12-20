---
name: computer-use
description: Operate native desktop apps in the user's foreground Arch Linux Hyprland session. Use for screenshots, window focus, mouse clicks, and keyboard input. For browser pages, use the ardia skill and CLI.
---

# Desktop computer use

Use the app's CLI when it can do the job directly. For browser pages, read the [ardia skill](/home/leoz/.agents/skills/ardia/SKILL.md) and use `ardia repl`.

Run desktop commands from the user's graphical session. The tools below are available on the current machine. Check the specific tool if it fails on another machine or in another session.

- **Find and focus.** Use `hyprctl -j clients` to find the window and `hyprctl -j activewindow` to verify focus before typing. Use current Lua syntax, for example `hyprctl eval 'hl.dispatch(hl.dsp.focus({ window = hl.get_window("address:0xADDRESS") }))'` with the address from the client list. [Hyprland dispatchers](https://wiki.hypr.land/0.57.0/configuring/core/dispatchers/)
- **Look.** Save a PNG to a temporary path with `grim -s 1 /path/to/shot.png` and inspect it with the image viewer tool. Use `-g 'X,Y WIDTHxHEIGHT'` to crop to known global logical coordinates or `-o OUTPUT` to capture one monitor. Get output origins with `hyprctl -j monitors`. With `-s 1`, add the crop or monitor origin to the image coordinates before moving the cursor. `slurp` is available for interactive region selection.
- **Click and scroll.** Move with `hyprctl eval 'hl.dispatch(hl.dsp.cursor.move({ x = 100, y = 200 }))'` using global logical coordinates. Then use `ydotool click 0xC0` for left click or `ydotool click 0xC1` for right click. Use `ydotool mousemove --wheel -- 0 -1` to scroll down one step. If ydotool cannot connect, check `pgrep -ax ydotoold` and whether `YDOTOOL_SOCKET` points to the session's daemon.
- **Type.** Use `wtype -- 'text'` for text, `wtype -k Return` for Enter, and `wtype -M ctrl -k a -m ctrl` for Ctrl+A. For multiline text when paste is appropriate, use `wl-copy` and the app's paste shortcut. This changes the user's clipboard.

Prefer known keyboard shortcuts to coordinate clicks. Use a fresh screenshot after layout changes, dialogs, or navigation before clicking again. Verify the outcome with window state or a targeted screenshot, then remove temporary captures.
