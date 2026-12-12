#!/usr/bin/env bash
# 14 · Errors and cleanup
#
# `trap 'commands' EXIT` runs cleanup on the way out, even when the script
# fails early. Create the resource first, then register its cleanup.
#
# TODO: make `main` remove its temp file on exit by trapping EXIT.
#
# HINT: register the trap right after `mktemp`.
# HINT: single quotes keep the trap command for later; the variable is read
# when the trap fires.
# HINT: `rm -f` ignores a file that is already gone.

main() {
  tmp=$(mktemp)
  trap 'rm -f "$tmp"' EXIT
  echo data >"$tmp"
  echo "$tmp"
}

# Run main only when this file is executed, not when the checker sources it.
if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  main
fi

# ------------------- don't edit below -------------------
bashling_test() {
  local out result
  out=$(bash "$BASHLING_FILE")
  assert_ne "$out" ''
  result=$([[ -e $out ]] && echo present || echo gone)
  rm -f "$out"
  assert_eq "$result" 'gone'
}
