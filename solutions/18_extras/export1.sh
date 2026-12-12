#!/usr/bin/env bash
# 18 · Extras — environment
#
# A plain assignment makes a shell variable. `export` also puts it in the
# environment, so child processes (like another bash) inherit it.
#
# TODO: export GREETING so the child bash in `child_value` prints hello.
#
# HINT: `export NAME=value` assigns and exports in one step.
# HINT: the child is a separate process; it only sees exported variables.

unset GREETING
export GREETING=hello

child_value() {
  bash -c 'printf "%s\n" "${GREETING:-unset}"'
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(child_value)" 'hello'
}
