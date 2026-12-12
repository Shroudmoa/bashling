#!/usr/bin/env bash
# 06 · Conditionals
#
# `case` matches a value against patterns; separate alternatives with `|`.
#
# TODO: make action print:
#       start or up   -> starting
#       stop or down  -> stopping
#       status        -> running
#       anything else -> unknown
#
# HINT: end each branch with ;;
# HINT: the catch-all pattern is *

action() {
  case $1 in
    start|up)  printf 'starting\n' ;;
    stop|down) printf 'stopping\n' ;;
    status)    printf 'running\n' ;;
    *)         printf 'unknown\n' ;;
  esac
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(action start)" 'starting'
  assert_eq "$(action up)" 'starting'
  assert_eq "$(action stop)" 'stopping'
  assert_eq "$(action down)" 'stopping'
  assert_eq "$(action status)" 'running'
  assert_eq "$(action restart)" 'unknown'
}
