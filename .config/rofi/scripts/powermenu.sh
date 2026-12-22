#!/usr/bin/env bash

theme="$HOME/.config/rofi/themes/powermenu.rasi"
confirm_theme="$HOME/.config/rofi/themes/powermenu-confirm.rasi"

shutdown_icon=''
reboot_icon=''
lock_icon='󰌾'
suspend_icon='󰒲'
logout_icon='󰍃'
yes_icon='󰄬'
no_icon='󰅖'

searchable_option() {
	printf '%s\0meta\x1f%s\n' "$1" "$2"
}

choose_action() {
	{
		searchable_option "$lock_icon" lock
		searchable_option "$suspend_icon" suspend
		searchable_option "$logout_icon" logout
		searchable_option "$reboot_icon" reboot
		searchable_option "$shutdown_icon" shutdown
	} | rofi -replace -dmenu -i -no-custom -theme "$theme" \
		-theme-str 'mainbox {children: [ "listview" ];}'
}

is_confirmed() {
	local action_icon="$1" action_name="$2" answer
	answer="$({
		searchable_option "$yes_icon" yes
		searchable_option "$no_icon" no
	} | rofi -replace -dmenu -i -no-custom -theme "$confirm_theme" \
		-theme-str "textbox-action-title {content: \"$action_icon  $action_name?\";}")"
	[[ "$answer" == "$yes_icon" ]]
}

case "$(choose_action)" in
	"$lock_icon") pidof hyprlock || hyprlock ;;
	"$suspend_icon") is_confirmed "$suspend_icon" Suspend && systemctl suspend ;;
	"$logout_icon") is_confirmed "$logout_icon" Logout && hyprctl dispatch 'hl.dsp.exit()' ;;
	"$reboot_icon") is_confirmed "$reboot_icon" Reboot && systemctl reboot ;;
	"$shutdown_icon") is_confirmed "$shutdown_icon" Shutdown && systemctl poweroff ;;
esac
