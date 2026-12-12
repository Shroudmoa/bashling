#!/usr/bin/env bash
# 01 · Hello, output
#
# `printf` fills placeholders in a format string, left to right.
#
# TODO: use printf to print exactly:
#     2026-12-13 · 42%
#
# The date is fixed for this exercise — do not call `date`.
# HINT: each `%s` eats one quoted argument.
# HINT: the `·` is literal text; put it in the format string.
# HINT: a percent sign inside an *argument* needs no escaping.

printf '%s · %s\n' '2026-12-13' '42%'

# ------------------- don't edit below -------------------
bashling_test() {
  assert_script_output '2026-12-13 · 42%'
}
