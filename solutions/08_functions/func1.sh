#!/usr/bin/env bash
# 08 · Functions
#
# Define a function with `name() { ...; }` and call it like any command.
# Its arguments are `$1`, `$2`, ... and `${2:-Hello}` supplies a default.
#
# TODO: make the second argument the greeting, and keep "Hello" as fallback.
#       `greet Ada` prints `Hello, Ada!`
#       `greet Ada Moin` prints `Moin, Ada!`
#
# HINT: name=$1, greeting=${2:-Hello}.
# HINT: print with printf '%s, %s!\n' "$greeting" "$name".

greet() {
  local name=$1 greeting=${2:-Hello}
  printf '%s, %s!\n' "$greeting" "$name"
}

greet Ada

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(greet Ada)" 'Hello, Ada!'
  assert_eq "$(greet Ada Moin)" 'Moin, Ada!'
  assert_eq "$(greet Ada '')" 'Hello, Ada!'
}
