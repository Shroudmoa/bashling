#!/usr/bin/env bash
# 14 · Errors
#
# `set -e` stops a script when a command fails, `set -u` catches unset
# variables, and `set -o pipefail` catches failures inside pipelines. A
# subshell `( ... )` keeps that failure contained.
#
# TODO: make `safe_div` print a/b, and for b=0 print `cannot divide by zero`
# on stderr and return 1.
#
# HINT: test `(( b == 0 ))` before dividing.
# HINT: `echo message >&2` writes to stderr; `return 1` reports failure.
# HINT: the body already runs inside the strict subshell.

safe_div() {
  local a=$1 b=$2
  (
    set -euo pipefail
    if (( b == 0 )); then
      echo "cannot divide by zero" >&2
      exit 1
    fi
    echo $(( a / b ))
  )
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(safe_div 10 2)" '5'
  assert_status 1 safe_div 1 0
  assert_eq "$(safe_div 1 0 2>&1)" 'cannot divide by zero'
}
