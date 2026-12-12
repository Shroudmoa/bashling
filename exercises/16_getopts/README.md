# 16 · getopts

`getopts` parses short options in a loop. In the option string, a colon after a
letter means that option takes an argument.

```bash
while getopts 'n:v' opt; do
  case $opt in
    n) name=$OPTARG ;;
    v) verbose=yes ;;
  esac
done
```

`$OPTARG` holds the argument for `-n`. `$OPTIND` tracks the next argument, so
reset it to `1` when a function may be called more than once.

## Further information

- [Bash manual — Bourne Shell Builtins](https://www.gnu.org/software/bash/manual/html_node/Bourne-Shell-Builtins.html)
- [Bash manual — Shell Parameters](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameters.html)
- [Bash manual — Positional Parameters](https://www.gnu.org/software/bash/manual/html_node/Positional-Parameters.html)
