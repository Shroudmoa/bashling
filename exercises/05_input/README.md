# 05 · Input

`read` takes one line from standard input. Use `-r` so backslashes are not
eaten, and loop with `IFS= read -r` to consume stdin line by line:

```bash
read -r name
printf 'Hi, %s!\n' "$name"

while IFS= read -r line; do
  printf '<%s>\n' "$line"
done
```

`IFS=` keeps leading and trailing spaces in `line`; without it `read` trims
them.

## Further information

- [Bash manual — Bourne Shell Builtins](https://www.gnu.org/software/bash/manual/html_node/Bourne-Shell-Builtins.html)
- [Bash manual — Redirecting Input](https://www.gnu.org/software/bash/manual/html_node/Redirecting-Input.html)
- [Bash manual — Word Splitting](https://www.gnu.org/software/bash/manual/html_node/Word-Splitting.html)
