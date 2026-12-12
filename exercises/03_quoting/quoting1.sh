#!/usr/bin/env bash
# 03 · Quoting
#
# Double quotes expand variables; single quotes keep every character literal.
#
# TODO: print exactly two lines:
#     Hello, world
#     Hello, $name
#
# HINT: the second line must show the text $name, not its value.
# HINT: single quotes stop expansion.

name=world

echo "Hello, $name"
echo "Hello, $name"

# ------------------- don't edit below -------------------
bashling_test() {
  assert_script_output $'Hello, world\nHello, $name'
}
