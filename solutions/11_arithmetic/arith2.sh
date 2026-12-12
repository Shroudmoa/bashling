#!/usr/bin/env bash
# 11 · Arithmetic
#
# `(( expression ))` evaluates arithmetic as a command: its status is 0 when
# the result is non-zero. `(( i += 1 ))` increments without expansion.
#
# TODO: make `count_evens` return how many numbers from 1 to $1 are even.
#
# HINT: test with `if (( i % 2 == 0 ))`.
# HINT: `(( total += 1 ))` adds one to total.
# HINT: avoid a bare `((i++))` under `set -e`; use `(( i += 1 ))`.

count_evens() {
  local n=$1 i=1 total=0
  while (( i <= n )); do
    if (( i % 2 == 0 )); then
      (( total += 1 ))
    fi
    (( i += 1 ))
  done
  printf '%s\n' "$total"
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(count_evens 10)" '5'
  assert_eq "$(count_evens 1)" '0'
  assert_eq "$(count_evens 0)" '0'
}
