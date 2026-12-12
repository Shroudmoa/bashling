#!/usr/bin/env bash
# 08 · Functions
#
# `local` keeps a variable inside the function. A function's return status is
# the exit status of its last command — not something it prints.
#
# TODO: make `is_even` return 0 for even numbers and 1 for odd ones.
#       Do not print anything.
#
# HINT: `(( n % 2 == 0 ))` exits 0 when the test is true.
# HINT: the last command in the function is its status.

is_even() {
  local n=$1
  if (( n % 2 == 0 )); then
    echo 'even'
  else
    echo 'odd'
  fi
}

if is_even 4; then
  echo '4 is even'
fi

# ------------------- don't edit below -------------------
bashling_test() {
  assert_status 0 is_even 4
  assert_status 1 is_even 3
  assert_status 0 is_even 0
}
