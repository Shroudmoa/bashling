#!/usr/bin/env bash
# 07 · Loops
#
# The C-style `for ((init; condition; step))` loop counts with arithmetic.
#
# TODO: make `sum_to` add 1 through n and print the total.
#       `sum_to 5` should print 15, `sum_to 1` should print 1.
#
# HINT: start the counter at 1 and keep going while `i <= n`.
# HINT: the header is `for (( i = 1; i <= n; i++ )); do`.

sum_to() {
  local n=$1 total=0 i
  for (( i = 1; i <= n; i++ )); do
    total=$(( total + i ))
  done
  printf '%s\n' "$total"
}

sum_to 5

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(sum_to 5)" '15'
  assert_eq "$(sum_to 1)" '1'
  assert_eq "$(sum_to 0)" '0'
}
