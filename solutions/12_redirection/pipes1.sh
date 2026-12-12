#!/usr/bin/env bash
# 12 · Redirection
#
# A pipeline connects one command's stdout to the next command's stdin:
# `producer | consumer`.
#
# TODO: make `count_errors` read stdin and print how many lines contain
# "error" (lowercase, case-sensitive).
#
# HINT: `grep -c pattern` prints the number of matching lines.
# HINT: don't add `-i`; ERROR must not count.

count_errors() {
  grep -c 'error'
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(printf 'ok\nerror one\nERROR\nerror two\n' | count_errors)" '2'
  assert_eq "$(printf 'error a\nerror b\nerror c\n' | count_errors)" '3'
}
