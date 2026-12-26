#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

echo -e "dfault-alacritty Installation [START]\n"

if [ -d "$CONFIG_DIR/alacritty" ] && [ ! -L "$CONFIG_DIR/alacritty" ]; then
    rm -rf -- "$CONFIG_DIR/alacritty"
fi
ln -sfnv "$SCRIPT_DIR" "$CONFIG_DIR/alacritty"

case "$(uname -s)" in
	Linux*)
		ln -sfnv "$SCRIPT_DIR/keyboard-linux.toml" "$SCRIPT_DIR/keyboard.toml"
		;;
	Darwin*)
		ln -sfnv "$SCRIPT_DIR/keyboard-macos.toml" "$SCRIPT_DIR/keyboard.toml"
		;;
	*)
		echo "[ERROR] Unsupported OS: $(uname -s)"
		exit 1
		;;
esac

echo -e "\ndfault-alacritty Installation [END]"
