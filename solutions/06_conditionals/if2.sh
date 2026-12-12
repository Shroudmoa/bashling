#!/usr/bin/env bash
# 06 · Conditionals
#
# `[[ ... ]]` is bash's string test: -z is empty, ${#s} is the length.
#
# TODO: make classify print empty, short, or long:
#       empty string -> empty
#       1-3 characters -> short
#       anything longer -> long
#
# HINT: check -z first, then the length.
# HINT: [[ ${#1} -le 3 ]]

classify() {
  if [[ -z $1 ]]; then
    printf 'empty\n'
  elif [[ ${#1} -le 3 ]]; then
    printf 'short\n'
  else
    printf 'long\n'
  fi
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(classify '')" 'empty'
  assert_eq "$(classify 'abc')" 'short'
  assert_eq "$(classify 'abcd')" 'long'
}
