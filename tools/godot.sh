#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."

if [[ -z "${GODOT_BIN:-}" ]]; then
	GODOT_BIN=$(command -v godot || command -v godot4 || true)
	if [[ -z "$GODOT_BIN" && -x "$HOME/.local/opt/godot/godot" ]]; then
		GODOT_BIN="$HOME/.local/opt/godot/godot"
	elif [[ -z "$GODOT_BIN" && -x /Applications/Godot.app/Contents/MacOS/Godot ]]; then
		GODOT_BIN=/Applications/Godot.app/Contents/MacOS/Godot
	fi
fi
if [[ -z "$GODOT_BIN" ]]; then
	echo "Set GODOT_BIN to the Godot 4.8 stable executable." >&2
	exit 1
fi

case "${1:-}" in
	edit) exec "$GODOT_BIN" --editor --path . ;;
	check) cd tools; exec "$GODOT_BIN" --headless --script check.gd ;;
	*) echo "Usage: tools/godot.sh edit|check" >&2; exit 2 ;;
esac
