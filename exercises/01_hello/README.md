# 01 · Hello, output

`echo` is the simplest output command. It prints its arguments separated by
spaces, then a newline. Quotes decide what the shell does with the text before
`echo` sees it.

`printf` is the precise one: the first argument is a format string, and each
`%s` consumes one more argument. That makes it easy to control spacing, literal
punctuation and line breaks.

## Further information

- [Bash manual — `echo`](https://www.gnu.org/software/bash/manual/html_node/Bash-Builtins.html#index-echo)
- [Bash manual — `printf`](https://www.gnu.org/software/bash/manual/html_node/Bash-Builtins.html#index-printf)
- [Bash manual — Quoting](https://www.gnu.org/software/bash/manual/html_node/Quoting.html)
