#!/usr/bin/env bash
# 17 · Quiz — slugs
#
# Strings, files and command substitution: turn a title into a URL-friendly
# slug, write it to `slug.txt`, and print it.
#
# TODO: make `slugify` lowercase the title, turn spaces and punctuation into
# single `-`, trim leading/trailing `-`, write the slug to `slug.txt`, and
# print it. `Hello, Bash World!` must become `hello-bash-world`.
#
# HINT: `tr 'A-Z' 'a-z'` lowercases; `sed` can replace runs of other chars.
# HINT: `printf '%s\n' "$slug" >slug.txt`.
# HINT: run the filters with `LC_ALL=C` so the ranges stay ASCII.

slugify() {
  local title=$1 slug
  slug=$(printf '%s' "$title" | LC_ALL=C tr 'A-Z' 'a-z' \
    | LC_ALL=C sed 's/[^a-z0-9]/-/g; s/--*/-/g; s/^-//; s/-$//')
  printf '%s\n' "$slug" >slug.txt
  printf '%s\n' "$slug"
}

# ------------------- don't edit below -------------------
bashling_test() {
  assert_eq "$(slugify 'Hello, Bash World!')" 'hello-bash-world'
  assert_file_contains slug.txt 'hello-bash-world'
}
