#!/usr/bin/env gawk -f
@include "../../lib/aoc.awk"

BEGIN {
    DEBUG = 0
    FS = ""
    split("roygbv", COLOR_NAMES)
    for (i in COLOR_NAMES) {
        COLOR_NUMBER[COLOR_NAMES[i]] = i + 0
    }
    split("rvbgyo", PROGRAM_ORDER)
}
/^[roygbv]+$/ {
    split("", PROGRAM_COUNTS)
    for (i = 1; i <= NF; ++i) {
        ++PROGRAM_COUNTS[$i]
    }
    last_color = "r"
    distance = 0
    for (c = 1; c <= 6; ++c) {
        color = PROGRAM_ORDER[c]
        if (color in PROGRAM_COUNTS) {
            distance += 6 * PROGRAM_COUNTS[color]
            if (color != last_color) {
                distance -= 6
                first_move = COLOR_NUMBER[color] - COLOR_NUMBER[last_color]
                if (first_move < 0) {
                    first_move += 6
                }
                distance += first_move
            }
            last_color = color
        }
    }
    print distance
    next
}
{ aoc::data_error() }
