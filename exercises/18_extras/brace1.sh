#!/usr/bin/env bash
# 18 · Extras — brace expansion
#
# `{1..3}` and `{a,b}` expand into several words before the command runs.
# It is not a loop and it does not read variables: the braces must contain
# literal text.
#
# TODO: print three lines using brace expansion:
#     file1.log
#     file2.log
#     file3.log
#
# HINT: `printf '%s\n' file{1..3}.log`.
# HINT: brace expansion happens before the arguments reach printf.

printf '%s\n' file1.log file2.log

# ------------------- don't edit below -------------------
bashling_test() {
  assert_script_output $'file1.log\nfile2.log\nfile3.log'
}
