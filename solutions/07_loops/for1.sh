#!/usr/bin/env bash
# 07 · Loops
#
# `for name in "$@"` walks over a word list, one word per pass.
#
# TODO: make `sum_words` add up every argument and print the total.
#       `sum_words 1 2 3 4` should print 10.
#
# HINT: start `total` at 0 and loop over "$@".
# HINT: add inside the loop with total=$(( total + n )).

sum_words() {
  local total=0 n
  for n in "$@"; do
    total=$(( total + n ))
  done
  printf '%s\n' "$total"
}

sum_words 1 2 3 4

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(sum_words 1 2 3 4)" '10'
  assert_eq "$(sum_words 5 -2 0)" '3'
  assert_eq "$(sum_words 7)" '7'
}
