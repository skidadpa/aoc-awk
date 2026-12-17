#!/usr/bin/env gawk -f
@include "../../lib/aoc.awk"

BEGIN {
    FS = ""
    COUNT = 0
    DEBUG = 0
}

$0 !~ /^[roygbv?]+$/ { aoc::data_error() }

function yield(program,   i) {
    if (DEBUG) {
        printf("%s -> ", $0) > DFILE
        for (i = 0; i < length(program); ++i) {
            printf("%s", program[i]) > DFILE
        }
        printf(" (length %d)\n", length(program)) > DFILE
    }
    COUNT += length(program)
    next
}

{
    barcode_length = length($0)
    split("", program)
    for (num_instrs = 1; num_instrs <= barcode_length; ++num_instrs) {
        for (i = 0; i < num_instrs; ++i) {
            program[i] = "?"
        }
        for (i = 0; i < barcode_length; ++i) {
            ch = substr($0, i + 1, 1)
            if (ch == "?") {
                continue
            }
            if (program[i % num_instrs] == "?") {
                program[i % num_instrs] = ch
            } else if (program[i % num_instrs] != ch) {
                break
            }
        }
        if (i == barcode_length) {
            yield(program)
        }
    }
    aoc::compute_error("did not find a solution")
}

END {
    print COUNT
}
