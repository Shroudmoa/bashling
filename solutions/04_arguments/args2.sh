#!/usr/bin/env bash
# 04 · Arguments
#
# `shift` moves $2 to $1, $3 to $2, ... and decreases $#. Looping with shift
# consumes arguments one at a time.
#
# TODO: make join_words join every argument with ", " and print the result.
#       With no arguments it prints an empty line.
#
# HINT: build a string while (( $# )); then shift each round.
# HINT: "$@" keeps arguments with spaces together.

join_words() {
  local out='' word
  while (( $# )); do
    word=$1
    if [[ -z $out ]]; then
      out=$word
    else
      out="$out, $word"
    fi
    shift
  done
  printf '%s\n' "$out"
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(join_words a b c)" 'a, b, c'
  assert_eq "$(join_words 'one two' three)" 'one two, three'
  assert_eq "$(join_words)" ''
}
