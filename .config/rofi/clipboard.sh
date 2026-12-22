#!/usr/bin/env bash

dir="$HOME/.config/rofi"
theme='clipboard'

## Run
rofi -modi clipboard:~/.config/rofi/cliphist-rofi -show clipboard -theme ${dir}/${theme}.rasi
