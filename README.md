# Emoji Picker Linux

A small Windows-style emoji picker for Linux desktops.

It opens a custom GTK window with:

- a top close button
- a square emoji grid
- a fixed bottom category bar
- recents
- search
- copy/type modes

## Screenshot

<img src="docs/screenshots/hyprmojis-main.png" alt="Hyprmojis emoji picker window" width="390">

## Requirements

- Python 3
- GTK 4 Python bindings (`python-gobject`, `gtk4`)
- `wl-copy` for clipboard support
- `wtype` for typing into the focused app
- `notify-send` for fallback notifications

On Arch Linux:

```sh
sudo pacman -S python-gobject gtk4 wl-clipboard wtype libnotify
```

## Install

```sh
./install.sh
```

Then bind your compositor shortcut to:

```sh
/home/$USER/.local/bin/emoji-picker --both
```

For Hyprland:

```conf
bind = SUPER, semicolon, exec, /home/$USER/.local/bin/emoji-picker --both
bind = SUPER SHIFT, semicolon, exec, /home/$USER/.local/bin/emoji-picker --copy
bind = SUPER CTRL, semicolon, exec, /home/$USER/.local/bin/emoji-picker --type
```

## Usage

```sh
emoji-picker --both
emoji-picker --copy
emoji-picker --type
```

## Update Emoji Data

```sh
emoji-picker-update
```

This rebuilds `emoji.tsv` from Unicode's latest `emoji-test.txt` and appends local symbols/kaomoji extras from `emoji-extra.tsv`.
