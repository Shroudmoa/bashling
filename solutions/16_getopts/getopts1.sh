#!/usr/bin/env bash
# 16 · getopts
#
# `getopts` walks options one at a time. A leading `:` after an option letter
# means it takes an argument, available as `$OPTARG`.
#
# TODO: make `parse` understand `-n NAME` and `-v`, printing:
#     name=<NAME>
#     verbose=yes|no
# with `name=anon` and `verbose=no` by default.
#
# HINT: `while getopts 'n:v' opt; do ... done`.
# HINT: the case for `n` reads `$OPTARG`; `v` just sets a flag.
# HINT: reset `OPTIND` to 1 so repeated calls start over.

parse() {
  local name=anon verbose=no opt
  local OPTIND=1
  while getopts 'n:v' opt; do
    case $opt in
      n) name=$OPTARG ;;
      v) verbose=yes ;;
    esac
  done
  printf 'name=%s\nverbose=%s\n' "$name" "$verbose"
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(parse -n moa -v)" $'name=moa\nverbose=yes'
  assert_eq "$(parse)" $'name=anon\nverbose=no'
  assert_eq "$(parse -v -n ada)" $'name=ada\nverbose=yes'
}
