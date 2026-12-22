BEGIN {
    size = 454
    margin = 12
    font_size = 13
    line_height = 17

    char_width = font_size * 0.6
    max_columns = int((size - 2 * margin) / char_width)
    max_lines = int((size - margin) / line_height)
}

{
    remaining = printable($0)
    while (length(remaining) > max_columns && line_count <= max_lines) {
        cut = wrap_position(remaining)
        lines[++line_count] = substr(remaining, 1, cut)
        remaining = substr(remaining, cut + 1)
    }
    lines[++line_count] = remaining

    if (line_count > max_lines) exit
}

END {
    if (line_count > max_lines) {
        line_count = max_lines
        lines[max_lines] = substr(lines[max_lines], 1, max_columns - 1) "…"
    }

    printf "<svg xmlns='http://www.w3.org/2000/svg' width='%d' height='%d'>\n", size, size
    printf "<g font-family='%s' font-size='%d' fill='%s'>\n", font_family, font_size, text_color
    for (i = 1; i <= line_count; i++)
        printf "<text xml:space='preserve' x='%d' y='%d'>%s</text>\n", margin, i * line_height, escape_xml(lines[i])
    print "</g>\n</svg>"
}

function printable(text) {
    gsub(/\t/, "  ", text)
    gsub(/[[:cntrl:]]/, "", text)
    return text
}

function wrap_position(text,   position) {
    for (position = max_columns; position > max_columns / 2; position--)
        if (substr(text, position, 1) == " ") return position
    return max_columns
}

function escape_xml(text) {
    gsub(/&/, "\\&amp;", text)
    gsub(/</, "\\&lt;", text)
    gsub(/>/, "\\&gt;", text)
    return text
}
