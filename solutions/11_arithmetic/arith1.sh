#!/usr/bin/env bash
# 11 · Arithmetic
#
# `$(( expression ))` evaluates arithmetic and expands to the result.
#
# TODO: make `stats` print the sum, difference, product, quotient and
# remainder of its two arguments, separated by spaces.
#
# HINT: the five operators are + - * / and %.
# HINT: `$((a + b))` is an expansion; use it as a printf argument.

stats() {
  local a=$1 b=$2
  printf '%s %s %s %s %s\n' "$((a + b))" "$((a - b))" "$((a * b))" "$((a / b))" "$((a % b))"
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(stats 7 2)" '9 5 14 3 1'
  assert_eq "$(stats 10 4)" '14 6 40 2 2'
}
