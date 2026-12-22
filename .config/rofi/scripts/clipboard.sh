#!/usr/bin/env bash

rofi_dir="$HOME/.config/rofi"

rofi \
	-modi "clipboard:$rofi_dir/scripts/clipboard-entries.sh" \
	-show clipboard \
	-theme "$rofi_dir/themes/clipboard.rasi"
