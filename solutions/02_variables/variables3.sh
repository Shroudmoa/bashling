#!/usr/bin/env bash
# 02 · Variables
#
# Command substitution captures the output of a command:
#     result=$(some command)
#
# TODO: set `upper` to the value of `word` in uppercase. Use a command
# substitution; don't type "BASH" by hand.
#
# HINT: inside $( ) run: printf '%s' "$word" | tr '[:lower:]' '[:upper:]'

word=bash
upper=$(printf '%s' "$word" | tr '[:lower:]' '[:upper:]')

echo "$upper"

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$upper" 'BASH'
  assert_script_output 'BASH'
}
