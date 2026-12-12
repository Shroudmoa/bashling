#!/usr/bin/env bash
# 00 · Intro
#
# Every bashling exercise is a real bash script. The check runs it and compares
# the result with what the TODO asks for.
#
# TODO: make this script print exactly:
#     Hello, bashling!
#
# HINT: `echo` prints its arguments and a newline.
# HINT: The exclamation mark is just part of the text; keep it inside quotes.

echo "Hello, bashling!"

# ------------------- don't edit below -------------------
bashling_test() {
  assert_script_output 'Hello, bashling!'
}
