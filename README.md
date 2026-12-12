# bashling

Learn **bash** by fixing broken scripts — a tiny [rustlings](https://github.com/rust-lang/rustlings)
for the shell. One concept per exercise, checked after every save, all in plain
bash.

```bash
./bashling            # interactive session: watch the current exercise
```

No dependencies besides `bash` (4+), coreutils and git (only for `reset`).

## Commands

| command | what it does |
| --- | --- |
| `./bashling` | interactive session for the current exercise |
| `./bashling run [name]` | check one exercise and exit |
| `./bashling list` | all exercises with `[x]` / `[>]` / `[ ]` |
| `./bashling hint [name]` | print the hints |
| `./bashling solution [name]` | show the reference solution |
| `./bashling next` | check current, mark done, move on |
| `./bashling reset [name]` | restore one exercise (`--all` = start over) |
| `./bashling selftest` | every exercise fails, every solution passes |

Progress is stored in `.bashling_state` (gitignored).

## What you learn

| | |
| --- | --- |
| 00 intro | the loop: edit → save → check |
| 01 hello | `echo`, `printf`, quoting output |
| 02 variables | assignment, expansion, command substitution, defaults |
| 03 quoting | strong vs weak quotes, `"$@"` |
| 04 arguments | `$1`, `$#`, `shift`, `"$@"` |
| 05 input | `read -r`, `while read`, stdin |
| 06 conditionals | `[ ]`, `[[ ]]`, `case` |
| 07 loops | `for`, C-style `for`, `while`, `until` |
| 08 functions | arguments, `local`, return statuses |
| 09 arrays | indexed + associative, `"${a[@]}"` |
| 10 strings | length, slices, replace, case, prefix/suffix |
| 11 arithmetic | `$(( ))`, `(( ))`, increments |
| 12 redirection | `>`, `2>`, `>>`, pipes, heredocs |
| 13 status | `$?`, `&&`, `||` |
| 14 errors | `set -euo pipefail`, `trap` cleanup |
| 15 globbing | `*`, `nullglob`, safe file loops |
| 16 getopts | flags and option arguments |
| 17 quizzes | mixed practice |
| 18 extras | `export`, brace expansion, `<(...)`, here-strings |

Read the topic README in each `exercises/<section>/` folder for the short
explanation and links to the Bash manual.

## Exercise contract

Every file under `exercises/` is a runnable bash script that ends with the same
marker and a `bashling_test` function:

```bash
#!/usr/bin/env bash
# TODO: make this print "hi"
echo "hello"

# ------------------- don't edit below -------------------
bashling_test() {
  assert_script_output 'hi'
}
```

The runner sources the script in a throwaway directory, then calls
`bashling_test` with `set -e`. Available assertions (`lib/check.sh`):

- `assert_eq actual expected`
- `assert_ne actual unexpected`
- `assert_contains haystack needle`
- `assert_match value regex`
- `assert_status expected command...`
- `assert_script_output expected` — runs the exercise as a process, compares stdout
- `assert_file_exists path`
- `assert_file_contains path needle`

Hints are ordinary comments anywhere in the file:

```bash
# HINT: quote the argument so spaces survive.
```

`solutions/` mirrors `exercises/` and holds the fixed version of every file.
Run `./bashling selftest` after adding a pair: the original must fail, the
solution must pass.

## Add a topic

1. `exercises/NN_name/README.md` — one short explanation + manual links.
2. `exercises/NN_name/thing.sh` — the broken lesson following the contract.
3. `solutions/NN_name/thing.sh` — the same file, fixed.
4. `./bashling selftest`

That's it. The runner discovers files by sorted path; no registry to update.
