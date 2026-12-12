#!/usr/bin/env bash
# 02 · Variables
#
# TODO: store the word bashling in a variable named `name`, then print:
#     Hello, bashling!
#
# HINT: assignment is `name=value` — no spaces around the `=`.
# HINT: expand it inside double quotes: "Hello, $name!"

name = "bashling"

echo "Hello, $name!"

# ------------------- don't edit below -------------------
bashling_test() {
  assert_script_output 'Hello, bashling!'
}
