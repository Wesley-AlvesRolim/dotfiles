#!/usr/bin/env bash

rofi_dir="$HOME/.config/rofi"
colors_file="$rofi_dir/themes/catppuccin.rasi"
tokens_file="$rofi_dir/themes/tokens.rasi"
text_to_svg_script="$rofi_dir/scripts/text-to-svg.awk"
previews_dir="${XDG_RUNTIME_DIR:-$HOME/.cache}/cliphist-previews"
image_pattern='^\[\[ binary data .+ (png|jpe?g|webp|gif|bmp|tiff?) ([0-9]+x[0-9]+) \]\]$'
max_preview_bytes=8000

text_icon='󰦨'
image_icon='󰋩'

decode_entry() {
    cliphist decode <<<"$1"
}

theme_value() {
    local name="$1" file="$2"
    sed -nE "s/^ *$name: *\"?([^\";]+)\"?;.*/\1/p" "$file"
}

is_up_to_date() {
    local preview="$1"
    [[ -s "$preview" &&
        "$preview" -nt "$colors_file" &&
        "$preview" -nt "$tokens_file" &&
        "$preview" -nt "$text_to_svg_script" ]]
}

draw_text() {
    head -c "$max_preview_bytes" |
        iconv -c -f UTF-8 -t UTF-8 |
        LC_ALL=C.UTF-8 gawk -v text_color="$text_color" -v font_family="$font_family" -f "$text_to_svg_script"
}

preview_path() {
    local id="$1" content="$2" extension="$3"
    local slug="${content//[^a-zA-Z0-9]/}"
    REPLY="$previews_dir/$id-${slug:0:80}.$extension"
}

print_row() {
    local entry="$1" label="$2" preview="$3"
    printf '%s\0display\x1f%s\x1ficon\x1f%s\n' "$entry" "$label" "$preview"
}

list_entries() {
    local id content entry preview
    local -A current_previews=()
    local text_color font_family
    text_color="$(theme_value foreground "$colors_file")"
    font_family="$(theme_value font-text "$tokens_file")"
    font_family="${font_family% *}"

    mkdir -p -m 700 "$previews_dir"

    while IFS=$'\t' read -r id content; do
        entry="$id"$'\t'"$content"

        if [[ "$content" =~ $image_pattern ]]; then
            local format="${BASH_REMATCH[1]}" dimensions="${BASH_REMATCH[2]}"
            preview_path "$id" "$content" "$format"; preview="$REPLY"
            [[ -s "$preview" ]] || decode_entry "$entry" > "$preview"
            print_row "$entry" "$image_icon  Image $dimensions" "$preview"
        else
            preview_path "$id" "$content" svg; preview="$REPLY"
            is_up_to_date "$preview" || decode_entry "$entry" | draw_text > "$preview"
            print_row "$entry" "$text_icon  $content" "$preview"
        fi

        current_previews["$preview"]=1
    done < <(cliphist list)

    remove_previews_missing_from current_previews
}

remove_previews_missing_from() {
    local -n kept_previews="$1"
    local preview
    for preview in "$previews_dir"/*; do
        [[ -n "${kept_previews[$preview]}" ]] || rm -f -- "$preview"
    done
}

copy_entry() {
    decode_entry "$1" | wl-copy
}

if [[ -z "$1" ]]; then
    list_entries
else
    copy_entry "$1"
fi
