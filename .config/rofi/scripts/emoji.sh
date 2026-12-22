#!/usr/bin/env bash

theme="$HOME/.config/rofi/themes/list.rasi"

rofimoji \
	--selector rofi \
	--selector-args="-replace -theme $theme -theme-str 'mainbox { children: [\"inputbar\", \"listview\"];}'" \
	--action copy \
	--clipboarder wl-copy
