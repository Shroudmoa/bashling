#!/usr/bin/env bash
# 01 · Hello, output
#
# One command per line prints one line of text.
#
# TODO: print these two lines, in this order:
#     Hello, bashling!
#     Bash is fun.
#
# HINT: add a second `echo` below the first one.
# HINT: keep each line inside double quotes.

echo "Hello, bashling!"
echo "Bash is fun."

# ------------------- don't edit below -------------------
bashling_test() {
  assert_script_output $'Hello, bashling!\nBash is fun.'
}
