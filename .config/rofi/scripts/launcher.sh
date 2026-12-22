#!/usr/bin/env bash

theme="$HOME/.config/rofi/themes/list.rasi"

if pgrep -x rofi > /dev/null; then
	killall rofi
else
	rofi -show drun -theme "$theme"
fi
