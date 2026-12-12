# 14 · Errors

Strict mode makes failures loud instead of silent:

```bash
set -euo pipefail
```

- `-e` exit when a command fails
- `-u` treat unset variables as errors
- `-o pipefail` a pipeline fails if any part fails

A subshell `( ... )` runs those settings in a child shell, so a failure stops the
subshell without killing the caller.

`trap 'cleanup' EXIT` runs cleanup when the shell exits, including after an
error. Create the file first, then register the trap.

```bash
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
```

## Further information

- [Bash manual — The Set Builtin](https://www.gnu.org/software/bash/manual/html_node/The-Set-Builtin.html)
- [Bash manual — Bourne Shell Builtins](https://www.gnu.org/software/bash/manual/html_node/Bourne-Shell-Builtins.html)
- [Bash manual — Shell Functions](https://www.gnu.org/software/bash/manual/html_node/Shell-Functions.html)
