#!/usr/bin/env bash
# 15 · Globbing
#
# An unmatched glob normally stays literal. `shopt -s nullglob` makes it
# expand to nothing, so a loop over `*.txt` is safe when there are no matches.
#
# TODO: make `txt_files` print each `*.txt` file in the current directory, one
# per line, and print nothing when there are none.
#
# HINT: save the old nullglob setting and restore it before returning.
# HINT: `for f in *.txt; do ...; done` visits the matches in glob order.
# HINT: `shopt -p nullglob` prints a command that restores the setting.

txt_files() {
  local f saved
  saved=$(shopt -p nullglob)
  shopt -s nullglob
  for f in *.txt; do
    printf '%s\n' "$f"
  done
  eval "$saved"
}

# ------------------- don't edit below -------------------
bashling_test() {
  printf 'one\n' >a.txt
  printf 'two\n' >b.txt
  printf 'note\n' >note.md
  assert_eq "$(txt_files)" $'a.txt\nb.txt'
  rm -f a.txt b.txt note.md
  assert_eq "$(txt_files)" ''
}
