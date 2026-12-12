#!/usr/bin/env bash
# 02 · Variables
#
# `${VAR:-default}` expands to $VAR, or to `default` when VAR is unset or empty.
#
# TODO: make `main` greet with $GREETING when it is set, and with "bashling"
# when it is unset or empty.
#
# HINT: one parameter expansion does it — no if needed.
# HINT: the syntax is ${NAME:-fallback}.

main() {
  echo "Hello, ${GREETING:-bashling}!"
}

main

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(main)" 'Hello, bashling!'
  assert_eq "$(GREETING=moin main)" 'Hello, moin!'
  assert_eq "$(GREETING= main)" 'Hello, bashling!'
}
