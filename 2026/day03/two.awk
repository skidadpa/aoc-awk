#!/usr/bin/env gawk -f
@include "../../lib/aoc.awk"
BEGIN {
    DEBUG = 0
    FS = ""
}
!WIDTH { WIDTH = NF }
$0 !~ /^[.#]+$/ { aoc::data_error() }
(WIDTH != NF) { aoc::data_error("width changed from " WIDTH " to " NF) }
{
    for (i = 1; i <= NF; ++i) {
        if ($i == "#") {
            if (DEBUG) {
                print "tree at [" i "," NR "]" > DFILE
            }
            TREES[i,NR] = 1
        }
    }
}
END {
    tree_count = 0
    HEIGHT = NR
    MAX_SIZE = (HEIGHT < WIDTH) ? HEIGHT : WIDTH
    for (size = 1; size < MAX_SIZE; ++size) {
        for (y = 1; y < HEIGHT; ++y) {
            if (y + size > HEIGHT) {
                break
            }
            for (x = 1; x < WIDTH; ++x) {
                if (x + size > WIDTH) {
                    break
                }
                for (o = 0; o < size; ++o) {
                    if (!(((x + o) SUBSEP y) in TREES)) {
                        continue
                    }
                    if (!(((x + size) SUBSEP (y + o)) in TREES)) {
                        continue
                    }
                    if (!((x SUBSEP (y + size - o)) in TREES)) {
                        continue
                    }
                    if (!(((x + size - o) SUBSEP (y + size)) in TREES)) {
                        continue
                    }
                    if (DEBUG) {
                        print "square of size", size, "at [" x "," y "]" > DFILE
                    }
                    ++tree_count
                }
            }
        }
    }
    print tree_count
}
