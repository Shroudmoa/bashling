#!/usr/bin/env bash
# 10 · Strings
#
# `${#s}` is a string's length; `${s:offset:length}` takes a slice.
#
# TODO: make `initials` return the first letter of every word, and `measure`
# print the number of characters in its argument.
#
# HINT: loop over the words in $1 and append ${word:0:1}.
# HINT: ${#s} counts characters; offsets are zero-based.

initials() {
  local s=$1 word out=
  for word in $s; do
    out+=${word:0:1}
  done
  printf '%s\n' "$out"
}

measure() {
  printf '%s\n' "${#1}"
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(initials 'Ada Lovelace')" 'AL'
  assert_eq "$(initials 'grace brewster hopper')" 'gbh'
  assert_eq "$(measure 'bashling')" '8'
  assert_eq "$(measure '')" '0'
}
