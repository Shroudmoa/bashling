#!/usr/bin/env bash
# 04 · Arguments
#
# Positional parameters: $1, $2, ... are the arguments, $# is how many there are.
#
# TODO: make describe report its arguments:
#     describe one two  ->  2 args: one two
#     describe one      ->  1 arg: one
#
# HINT: check $# before reading $2.
# HINT: printf '2 args: %s %s\n' "$1" "$2"

describe() {
  if (( $# == 2 )); then
    printf '2 args: %s %s\n' "$1" "$2"
  else
    printf '1 arg: %s\n' "$1"
  fi
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(describe one two)" '2 args: one two'
  assert_eq "$(describe one)" '1 arg: one'
}
