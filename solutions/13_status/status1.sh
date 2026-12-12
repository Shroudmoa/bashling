#!/usr/bin/env bash
# 13 · Exit status
#
# Every command leaves a status in `$?`: 0 means success, anything else means
# failure. Capture the status right after the command you care about.
#
# TODO: make `classify_status` print `ok` for 0 and `fail` otherwise, and make
# `try_grep` print `found` or `missing`.
#
# HINT: save `$?` in a variable before running another command.
# HINT: `cmd && echo found || echo missing` is a short test.
# HINT: grep exits 0 on a match, 1 when it finds nothing.

classify_status() {
  local code=$1 status
  (exit "$code")
  status=$?
  if (( status == 0 )); then
    echo ok
  else
    echo fail
  fi
}

try_grep() {
  local needle=$1 file=$2
  grep -q -- "$needle" "$file" && echo found || echo missing
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(classify_status 0)" 'ok'
  assert_eq "$(classify_status 1)" 'fail'

  printf 'hay needle stack\n' >needle.txt
  assert_eq "$(try_grep needle needle.txt)" 'found'
  assert_eq "$(try_grep absent needle.txt)" 'missing'
  rm -f needle.txt
}
