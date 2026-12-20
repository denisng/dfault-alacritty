#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

echo -e "dfault-alacritty Installation [START]\n"

mkdir -p "$CONFIG_DIR/alacritty"
ln -sfn "$SCRIPT_DIR/alacritty.toml" "$CONFIG_DIR/alacritty/alacritty.toml"
ln -sfn "$SCRIPT_DIR/font.toml" "$CONFIG_DIR/alacritty/font.toml"
ln -sfn "$SCRIPT_DIR/window.toml" "$CONFIG_DIR/alacritty/window.toml"

echo -e "\ndfault-alacritty Installation [END]"
