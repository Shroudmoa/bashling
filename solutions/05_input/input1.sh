#!/usr/bin/env bash
# 05 · Input
#
# `read -r name` reads one line from stdin into `name`. `-r` keeps
# backslashes literal.
#
# TODO: read one line into `name` and print:
#     Hi, <name>!
#
# HINT: read -r name reads the next line.
# HINT: printf 'Hi, %s!\n' "$name"

read -r name
printf 'Hi, %s!\n' "$name"

# ------------------- don't edit below -------------------
bashling_test() {
  assert_script_output 'Hi, Alice!' <<< 'Alice'
}
