# 04 · Arguments

A script or function receives its arguments as positional parameters. `$1` is
the first, `$#` is the count, and `"$@"` is the whole list:

```bash
describe() {
  printf '%s args\n' "$#"
  printf 'first: %s\n' "$1"
}
describe one "two words"
```

`shift` drops `$1` and slides the rest down, which is handy for consuming
arguments in a loop.

## Further information

- [Bash manual — Positional Parameters](https://www.gnu.org/software/bash/manual/html_node/Positional-Parameters.html)
- [Bash manual — Special Parameters](https://www.gnu.org/software/bash/manual/html_node/Special-Parameters.html)
- [Bash manual — Bourne Shell Builtins](https://www.gnu.org/software/bash/manual/html_node/Bourne-Shell-Builtins.html)
