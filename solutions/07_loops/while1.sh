#!/usr/bin/env bash
# 07 · Loops
#
# `while condition; do ...; done` repeats while the condition succeeds.
# A counting loop needs its counter changed inside the body.
#
# TODO: make `countdown 3` print `3 2 1 go`. Start at n and walk down to 1.
#
# HINT: the loop condition is `(( i > 0 ))`.
# HINT: set `i` to `$n`, then decrement with `i=$(( i - 1 ))` at the end.

countdown() {
  local n=$1 i=$1 out=''
  while (( i > 0 )); do
    out+="$i "
    i=$(( i - 1 ))
  done
  printf '%s\n' "${out}go"
}

countdown 3

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(countdown 3)" '3 2 1 go'
  assert_eq "$(countdown 1)" '1 go'
  assert_eq "$(countdown 0)" 'go'
}
