#!/usr/bin/env gawk -f
@include "../../lib/aoc.awk"

BEGIN {
    FS = "[\\]]? ?[\\[]?"
    split("", OPERATORS)
    split("", VALUES)
    DEBUG = 0
}

{
    for (i = 2; i < NF; ++i) {
        switch ($i) {
        case /^[[:digit:]]+$/:
            OPERATORS[$i] = "A"
            VALUES[$i][1] = $i + 0
            break
        case /^[*/][[:digit:]]+$/:
            OPERATORS[$i] = substr($i, 1, 1)
            VALUES[$i][1] = substr($i,2) + 0
            break
        case /^[[:digit:]]+->[[:digit:]]+$/:
            OPERATORS[$i] = "->"
            match($i, /^([[:digit:]]+)->([[:digit:]]+)$/, VALUES[$i])
            break
        case "oct":
        case "bksp":
            OPERATORS[$i] = $i
            split("", VALUES[$i])
            break
        default:
            aoc::data_error("illegal button [" $i "]")
        }
    }
}

function describe(button) {
    switch (OPERATORS[button]) {
    case "A":
        return "append a " VALUES[button][1]
    case "*":
        return "multiply by " VALUES[button][1]
    case "/":
        return "divide by " VALUES[button][1]
    case "->":
        return "replace " VALUES[button][1] " with " VALUES[button][2]
    case "oct":
        return "convert to octal"
    case "bksp":
        return "delete righmost digit"
    default:
        aoc::compute_error("illegal operator type " OPERATORS[button])
    }
}

function press(button, value) {
    switch (OPERATORS[button]) {
    case "A":
        value = value * 10 + VALUES[button][1]
        break
    case "*":
        value = value * VALUES[button][1]
        break
    case "/":
        value = int(value / VALUES[button][1])
        break
    case "->":
        value = int(gensub(VALUES[button][1], VALUES[button][2], "g", value))
        break
    case "oct":
        value = int(sprintf("%o", value))
        break
    case "bksp":
        value = int(value / 10)
        break
    default:
        aoc::compute_error("illegal operator type " OPERATORS[button])
    }
    if (value > 9999) {
        return "0"
    }
    return "" value
}

END {
    if (DEBUG) {
        print "BUTTONS:" > DFILE
        for (button in OPERATORS) {
            printf(" [%s]: %s\n", button, describe(button)) > DFILE
        }
    }
    PRESSES[0][0] = ""
    REACHABLE[0] = "(no buttons pushed)"
    if (DEBUG > 4) {
        for (value in REACHABLE) {
            printf("%d: %s\n", value, REACHABLE[value]) > DFILE
        }
    }
    num_pressed = 0
    while (num_pressed in PRESSES) {
        for (value in PRESSES[num_pressed]) {
            if (DEBUG > 14) {
                printf("%d:", value) > DFILE
                for (button in OPERATORS) {
                    printf(" %d[%s]", press(button, value), button) > DFILE
                }
                printf("\n") > DFILE
            }
            for (button in OPERATORS) {
                new_value = press(button, value)
                if (!(new_value in REACHABLE)) {
                    seq = PRESSES[num_pressed][value] "[" button "]"
                    PRESSES[num_pressed + 1][new_value] = REACHABLE[new_value] = seq
                    if (DEBUG > 4) {
                        printf("%d: %s\n", new_value, seq) > DFILE
                    }
                }
            }
        }
        ++num_pressed
    }
    sum = 0
    if (DEBUG) {
        PROCINFO["sorted_in"] = "@ind_num_asc"
        for (value in REACHABLE) {
            printf("%d: %s\n", value, REACHABLE[value]) > DFILE
        }
    }
    for (value in REACHABLE) {
        sum += value
    }
    print sum
}
