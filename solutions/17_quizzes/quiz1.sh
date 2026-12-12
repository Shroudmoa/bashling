#!/usr/bin/env bash
# 17 · Quiz — orders
#
# Mix arguments, arithmetic and conditionals: multiply, then apply a discount
# when the quantity is high.
#
# TODO: make `order_total qty price` print qty * price, minus 10% when qty is
# greater than 10. Use integer arithmetic.
#
# HINT: `total=$(( qty * price ))`.
# HINT: `if (( qty > 10 )); then ...; fi`.
# HINT: 10% off is `total * 9 / 10`.

order_total() {
  local qty=$1 price=$2 total
  total=$(( qty * price ))
  if (( qty > 10 )); then
    total=$(( total * 9 / 10 ))
  fi
  echo "$total"
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(order_total 5 4)" '20'
  assert_eq "$(order_total 20 5)" '90'
}
