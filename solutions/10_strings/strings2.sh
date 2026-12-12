#!/usr/bin/env bash
# 10 · Strings
#
# Parameter expansion can change case, replace text and strip a suffix.
#
# TODO: make `clean` lowercase its argument, turn `-` into `_`, and drop a
# trailing `.txt` (after lowercasing, so `.TXT` works too).
#
# HINT: ${s,,} lowercases and ${s//-/_} replaces every dash.
# HINT: ${s%.txt} removes the shortest matching suffix.
# HINT: assign each step back to `s` before printing it.

clean() {
  local s=${1,,}
  s=${s//-/_}
  s=${s%.txt}
  printf '%s\n' "$s"
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(clean 'Bash-Rocks.txt')" 'bash_rocks'
  assert_eq "$(clean 'MY-FILE.TXT')" 'my_file'
  assert_eq "$(clean 'plain')" 'plain'
}
