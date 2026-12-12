#!/usr/bin/env bash
# 03 · Quoting
#
# "$@" expands to each argument as its own word, spaces intact. Unquoted $@
# splits arguments on whitespace.
#
# TODO: make print_args print one line per argument, wrapped in < >.
#
# HINT: quote the loop: for arg in "$@"; do ...
# HINT: printf '<%s>\n' "$arg"

print_args() {
  local arg
  for arg in "$@"; do
    printf '<%s>\n' "$arg"
  done
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(print_args one 'two words' three)" $'<one>\n<two words>\n<three>'
}
