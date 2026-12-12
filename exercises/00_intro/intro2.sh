#!/usr/bin/env bash
# 00 · Intro
#
# Bash reports a typo as "command not found". Read the error, find the line,
# fix the spelling.
#
# TODO: run this script and fix what makes it fail.

ecoh "Bashling is running"

# ------------------- don't edit below -------------------
bashling_test() {
  assert_script_output 'Bashling is running'
}
