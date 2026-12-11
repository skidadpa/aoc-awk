#!/usr/bin/env gawk -f
@include "../../lib/aoc.awk"

BEGIN {
    DEBUG = 0
    FS = ""
    split("roygbv", COLOR_NAMES)
    for (i in COLOR_NAMES) {
        COLOR_NUMBER[COLOR_NAMES[i]] = i + 0
    }
}
/^[roygbv]+$/ {
    position = 1
    distance = 0
    for (i = 1; i <= NF; ++i) {
        next_position = COLOR_NUMBER[$i]
        next_move = next_position - position
        if (next_move <= 0) {
            next_move += 6
        }
        if (DEBUG) {
            print "distance", next_move, "from", position, COLOR_NAMES[position], "to", next_position, $i
        }
        distance += next_move
        position = next_position
    }
    print distance
    next
}
{ aoc::data_error() }
