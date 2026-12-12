#!/usr/bin/env bash
# 07 · Loops
#
# `until condition; do ...; done` repeats *until* the condition succeeds —
# the opposite of `while`.
#
# TODO: double `value` until it reaches 100 and count each doubling.
#       `doublings` should print 7.
#
# HINT: start at `value=1 count=0`.
# HINT: add one to `count` every time through the loop.

doublings() {
  local value=1 count=0
  until (( value >= 100 )); do
    value=$(( value * 2 ))
    count=$(( count + 1 ))
  done
  printf '%s\n' "$count"
}

doublings

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(doublings)" '7'
}
