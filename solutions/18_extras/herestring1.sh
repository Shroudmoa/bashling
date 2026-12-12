#!/usr/bin/env bash
# 18 · Extras — here-strings
#
# `<<< "text"` feeds one line to a command's stdin, like a tiny file. It pairs
# nicely with `read`: `IFS='=' read -r key value <<< "$pair"`.
#
# TODO: make `split_pair` read a `key=value` argument and print the key and
# the value on separate lines.
#
# HINT: `IFS='=' read -r key value <<< "$1"`.
# HINT: set IFS only for the read command, not for the whole function.

split_pair() {
  local key value
  IFS='=' read -r key value <<< "$1"
  printf '%s\n%s\n' "$key" "$value"
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(split_pair name=ada)" $'name\nada'
  assert_eq "$(split_pair mode=debug)" $'mode\ndebug'
}
