# Assertion helpers for bashling exercises.
# Sourced by lib/run-exercise.sh before the exercise itself.

assert_eq() {
  local actual=${1-} expected=${2-}
  [[ $actual == "$expected" ]] && return 0
  printf 'FAIL\n  expected: %q\n  actual:   %q\n' "$expected" "$actual" >&2
  return 1
}

assert_ne() {
  local actual=${1-} unexpected=${2-}
  [[ $actual != "$unexpected" ]] && return 0
  printf 'FAIL\n  expected anything except: %q\n  actual: %q\n' "$unexpected" "$actual" >&2
  return 1
}

assert_contains() {
  local haystack=${1-} needle=${2-}
  [[ $haystack == *"$needle"* ]] && return 0
  printf 'FAIL\n  expected to contain: %q\n  actual: %q\n' "$needle" "$haystack" >&2
  return 1
}

assert_match() {
  local value=${1-} regex=${2-}
  [[ $value =~ $regex ]] && return 0
  printf 'FAIL\n  expected to match: %s\n  actual: %q\n' "$regex" "$value" >&2
  return 1
}

assert_status() {
  local expected=$1 status=0
  shift
  "$@" >/dev/null 2>&1 || status=$?
  (( status == expected )) && return 0
  printf 'FAIL\n  expected exit status: %s\n  actual exit status:   %s\n  command: %q\n' \
    "$expected" "$status" "$*" >&2
  return 1
}

# Run the exercise script as a process and compare its stdout.
# Stdin is inherited, so `assert_script_output ... <<< input` works.
assert_script_output() {
  local expected=${1-} output status=0
  output=$(bash "$BASHLING_FILE") || status=$?
  if (( status != 0 )); then
    printf 'FAIL\n  script exited with status %s (expected 0)\n' "$status" >&2
    return 1
  fi
  assert_eq "$output" "$expected"
}

assert_file_exists() {
  [[ -e ${1-} ]] && return 0
  printf 'FAIL\n  expected file to exist: %s\n' "${1-}" >&2
  return 1
}

assert_file_contains() {
  local file=${1-} needle=${2-}
  [[ -f $file ]] || { printf 'FAIL\n  no such file: %s\n' "$file" >&2; return 1; }
  grep -qF -- "$needle" "$file" 2>/dev/null && return 0
  printf 'FAIL\n  expected %s to contain: %q\n' "$file" "$needle" >&2
  return 1
}
