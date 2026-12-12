#!/usr/bin/env bash
# 06 · Conditionals
#
# `[ "$a" -gt "$b" ]` compares two integers and sets an exit status.
#
# TODO: make bigger print the larger of its two numeric arguments.
#       When they are equal, print that value.
#
# HINT: an if/else needs no `else` when both branches print one value.
# HINT: -gt means greater than.

bigger() {
  printf '%s\n' "$1"
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(bigger 10 8)" '10'
  assert_eq "$(bigger 32 42)" '42'
  assert_eq "$(bigger 5 5)" '5'
}
