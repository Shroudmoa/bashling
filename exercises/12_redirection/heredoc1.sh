#!/usr/bin/env bash
# 12 · Redirection
#
# A here-document feeds the following lines to a command's stdin. An unquoted
# delimiter (`<<EOF`) expands variables; a quoted one (`<<'EOF'`) does not.
#
# TODO: make `write_config` write config.ini with `name=$1` and `mode=$2`
# expanded, one per line, using a heredoc.
#
# HINT: remove the quotes from the delimiter to allow expansion.
# HINT: $1 and $2 are available inside an unquoted heredoc.

write_config() {
  cat > config.ini <<'EOF'
name=$1
mode=$2
EOF
}

# ------------------- don't edit below -------------------
bashling_test() {
  write_config demo release
  assert_eq "$(cat config.ini)" $'name=demo\nmode=release'
  write_config prod debug
  assert_file_contains config.ini 'name=prod'
  assert_file_contains config.ini 'mode=debug'
}
