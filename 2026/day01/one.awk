#!/usr/bin/env gawk -f
@include "../../lib/aoc.awk"
BEGIN {
    DEBUG = 0
}
/^[[:digit:]]+$/ {
    ++COUNTS[$1]
    next
}
{ aoc::data_error() }
END {
    PROCINFO["sorted_in"] = "@val_num_desc"
    if (DEBUG) {
        for (factor in COUNTS) {
            print COUNTS[factor], "instances of", factor > DFILE
        }
    }
    value = 1
    if (DEBUG) {
        print "multiplying first three factors:" > DFILE
    }
    for (factor in COUNTS) {
        value *= factor
        if (DEBUG) {
            print "", value > DFILE
        }
        if (++num_factors >= 3) {
            break
        }
    }
    print value
}
