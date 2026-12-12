#!/usr/bin/env bash
# 09 · Arrays
#
# An indexed array holds many values: `arr=(one two)`, append with
# `arr+=(three)`. `"${arr[@]}"` gives each element; `${#arr[@]}` is the count.
#
# TODO: copy the arguments into an array, append "zoe", then print the count
#       and the comma-joined names. `join_names ada bob` prints:
#         3
#         ada,bob,zoe
#
# HINT: `local arr=("$@")` copies every argument into an array.
# HINT: `${#arr[@]}` is the length; with IFS=',' `"${arr[*]}"` joins.

join_names() {
  local arr=("$@")
  local IFS=','
  arr+=("zoe")
  printf '%s\n%s\n' "${#arr[@]}" "${arr[*]}"
}

join_names ada bob

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(join_names ada bob)" $'3\nada,bob,zoe'
  assert_eq "$(join_names zoe)" $'2\nzoe,zoe'
}
