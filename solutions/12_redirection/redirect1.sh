#!/usr/bin/env bash
# 12 · Redirection
#
# `> file` sends stdout to a file, `2> file` sends stderr, and `>>` appends.
# `>&2` copies stdout onto stderr.
#
# TODO: make `collect` write "stdout line" to out.log, "stderr line" to
# stderr, and append "second" to out.log. It must print nothing itself.
#
# HINT: the test redirects the function's stderr: `collect 2> err.log`.
# HINT: `>` truncates, `>>` appends; use `>>` for the second line.

collect() {
  echo 'stdout line' > out.log
  echo 'stderr line' >&2
  echo 'second' >> out.log
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(collect 2> err.log)" ''
  assert_file_contains out.log 'stdout line'
  assert_file_contains out.log 'second'
  assert_file_contains err.log 'stderr line'
}
