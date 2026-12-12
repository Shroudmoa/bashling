# 08 · Functions

A function is a named block you call like a command. Its arguments are `$1`,
`$2`, ... and `"$@"` is all of them:

```bash
greet() {
  local name=$1              # local: invisible outside the function
  echo "Hello, $name!"
}

greet Ada
```

`return` is not how you send back text — print for data. The *return status* is
the exit status of the last command: 0 for success, non-zero for failure.

## Further information

- [Bash manual — Shell Functions](https://www.gnu.org/software/bash/manual/html_node/Shell-Functions.html)
- [Bash manual — Bash Builtins](https://www.gnu.org/software/bash/manual/html_node/Bash-Builtins.html)
- [Bash manual — Exit Status](https://www.gnu.org/software/bash/manual/html_node/Exit-Status.html)
