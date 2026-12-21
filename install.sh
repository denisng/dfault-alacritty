#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

echo -e "dfault-alacritty Installation [START]\n"

mkdir -p "$CONFIG_DIR/alacritty"
ln -sfnv "$SCRIPT_DIR/alacritty.toml" "$CONFIG_DIR/alacritty/alacritty.toml"
ln -sfnv "$SCRIPT_DIR/font.toml" "$CONFIG_DIR/alacritty/font.toml"
ln -sfnv "$SCRIPT_DIR/window.toml" "$CONFIG_DIR/alacritty/window.toml"

case "$(uname -s)" in
	Linux*)
		ln -sfnv "$SCRIPT_DIR/keyboard-linux.toml" "$CONFIG_DIR/alacritty/keyboard.toml"
		;;
	Darwin*)
		ln -sfnv "$SCRIPT_DIR/keyboard-macos.toml" "$CONFIG_DIR/alacritty/keyboard.toml"
		;;
	*)
		echo "[ERROR] Unsupported OS: $(uname -s)"
		exit 1
		;;
esac

echo -e "\ndfault-alacritty Installation [END]"
