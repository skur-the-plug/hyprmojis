#!/usr/bin/env sh
set -eu

install -d "$HOME/.local/bin"
install -d "$HOME/.local/share/emoji-picker"
install -d "$HOME/.config/wofi"

install -m 0755 bin/emoji-picker "$HOME/.local/bin/emoji-picker"
install -m 0755 bin/emoji-picker-gtk "$HOME/.local/bin/emoji-picker-gtk"
install -m 0755 bin/emoji-picker-update "$HOME/.local/bin/emoji-picker-update"

install -m 0644 data/emoji.tsv "$HOME/.local/share/emoji-picker/emoji.tsv"
install -m 0644 data/emoji-extra.tsv "$HOME/.local/share/emoji-picker/emoji-extra.tsv"
install -m 0644 config/emoji-picker.css "$HOME/.config/wofi/emoji-picker.css"

printf '%s\n' 'Installed emoji-picker.'
