#!/usr/bin/env bash
# 18 · Extras — process substitution
#
# `<(command)` runs a command and hands its output to another command as if it
# were a file. That is handy for tools that want filenames, like diff and comm.
#
# TODO: make `common_lines` print the lines that appear in both files, sorted.
#       The input files may be unsorted.
#
# HINT: sort each file first: comm -12 <(sort "$1") <(sort "$2").
# HINT: <(...) expands to a filename, not to a string.

common_lines() {
  comm -12 <(sort "$1") <(sort "$2")
}

# ------------------- don't edit below -------------------
bashling_test() {
  printf 'b\na\nc\n' > one.txt
  printf 'c\nb\nd\n' > two.txt
  assert_eq "$(common_lines one.txt two.txt)" $'b\nc'
  rm -f one.txt two.txt
}
