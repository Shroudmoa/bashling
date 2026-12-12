#!/usr/bin/env bash
# 09 · Arrays
#
# `declare -A` makes an associative array — a map from string keys to values.
# Read it with `${map[key]:-fallback}`.
#
# TODO: store the capitals in an associative array so that
#       `capital de` prints Berlin, `capital fr` prints Paris,
#       and any unknown code prints ?.
#
# HINT: `declare -A capitals=([de]=Berlin [fr]=Paris)`.
# HINT: look up `${capitals[$1]:-?}`.

capital() {
  declare -A capitals=([de]=Berlin [fr]=Paris)
  printf '%s\n' "${capitals[$1]:-?}"
}

capital de

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(capital de)" 'Berlin'
  assert_eq "$(capital fr)" 'Paris'
  assert_eq "$(capital xx)" '?'
}
