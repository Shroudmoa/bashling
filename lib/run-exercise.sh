#!/usr/bin/env bash
# Internal: run one exercise's bashling_test in a clean shell.
# usage: run-exercise.sh <lib/check.sh> <exercise.sh>
set -e

check_lib=$1
exercise=$2

# shellcheck source=/dev/null
source "$check_lib"

export BASHLING_FILE=$exercise

# Sourcing the exercise defines its functions and any top-level demo code.
# Silence stdout (the test does the asserting) but keep stderr, so syntax and
# command errors remain visible to the learner. Don't let a broken top-level
# line abort before the test function is defined.
set +e
source "$exercise" >/dev/null 2>&1 </dev/null
set -e

if ! declare -F bashling_test >/dev/null; then
  printf 'FAIL\n  %s has no bashling_test function\n' "$exercise" >&2
  exit 1
fi

bashling_test
