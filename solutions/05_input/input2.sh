#!/usr/bin/env bash
# 05 · Input
#
# `while IFS= read -r line; do ...; done` reads stdin one line at a time until
# EOF. `IFS=` stops read from trimming leading/trailing whitespace.
#
# TODO: make count_lines count the lines on stdin and print the number.
#
# HINT: start a counter at 0 and increment inside the loop.
# HINT: printf '%s\n' "$count" after the loop.

count_lines() {
  local line count=0
  while IFS= read -r line; do
    count=$((count + 1))
  done
  printf '%s\n' "$count"
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(printf 'a\nb\nc\n' | count_lines)" '3'
  assert_eq "$(printf '' | count_lines)" '0'
}
