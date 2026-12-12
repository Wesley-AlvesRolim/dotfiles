#!/bin/sh
# Prints the current media for hyprlock; prints nothing when no player is active.
title=$(playerctl metadata title 2>/dev/null) || exit 0
[ -n "$title" ] || exit 0
artist=$(playerctl metadata artist 2>/dev/null)
line="${artist:+$artist · }$title"
printf '󰎆  %s\n' "$(printf '%s' "$line" | cut -c1-70 | sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g')"
