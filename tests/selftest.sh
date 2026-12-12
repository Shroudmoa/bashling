#!/usr/bin/env bash
# Maintainer check: every exercise must fail in its shipped state, and every
# bundled solution must pass. Also checks that exercises/solutions mirror.
set -uo pipefail

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
EX="$ROOT/exercises"
SOL="$ROOT/solutions"
RUN="$ROOT/lib/run-exercise.sh"
LIB="$ROOT/lib/check.sh"

pass=0 fail=0 names=()

run_one() {
  local file=$1 tmp status=0
  tmp=$(mktemp -d)
  (cd "$tmp" && timeout 10 bash "$RUN" "$LIB" "$file" >/dev/null 2>&1) || status=$?
  rm -rf "$tmp"
  return "$status"
}

check_exercise() {
  local rel=$1 name
  name=$(basename "$rel" .sh)
  if [[ " ${names[*]} " == *" $name "* ]]; then
    printf 'DUPLICATE  %s\n' "$name"
    fail=$((fail + 1))
    return
  fi
  names+=("$name")

  if [[ ! -f "$SOL/$rel" ]]; then
    printf 'MISSING    solution/%s\n' "$rel"
    fail=$((fail + 1))
    return
  fi
  if run_one "$EX/$rel"; then
    printf 'BAD        exercises/%s passes without work\n' "$rel"
    fail=$((fail + 1))
    return
  fi
  if ! run_one "$SOL/$rel"; then
    printf 'BROKEN     solutions/%s does not pass\n' "$rel"
    fail=$((fail + 1))
    return
  fi
  printf 'ok         %s\n' "$rel"
  pass=$((pass + 1))
}

while IFS= read -r rel; do
  check_exercise "$rel"
done < <(cd "$EX" && find . -type f -name '*.sh' | sed 's|^\./||' | LC_ALL=C sort)

while IFS= read -r rel; do
  if [[ ! -f "$EX/$rel" ]]; then
    printf 'ORPHAN     solutions/%s\n' "$rel"
    fail=$((fail + 1))
  fi
done < <(cd "$SOL" && find . -type f -name '*.sh' | sed 's|^\./||' | LC_ALL=C sort)

printf '\n%d passed, %d failed\n' "$pass" "$fail"
(( fail == 0 ))
