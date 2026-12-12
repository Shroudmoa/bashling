#!/usr/bin/env bash
# 17 · Quiz — even sum
#
# A loop, a test and an accumulator.
#
# TODO: make `even_sum n` add up the even numbers from 1 to n and print the
# total.
#
# HINT: loop with `for (( i = 1; i <= n; i++ ))`.
# HINT: `(( i % 2 == 0 ))` is true for even numbers.
# HINT: add to `total` inside an `if`, not with a bare `&&`.

even_sum() {
  local n=$1 i total=0
  for (( i = 1; i <= n; i++ )); do
    if (( i % 2 == 0 )); then
      total=$(( total + i ))
    fi
  done
  echo "$total"
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(even_sum 10)" '30'
  assert_eq "$(even_sum 1)" '0'
}
