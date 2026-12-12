# 03 · Quoting

Quotes decide how bash parses a word. Double quotes expand variables and
command substitutions but keep the result as one word; single quotes keep
everything literal:

```bash
name=world
echo "Hello, $name"   # Hello, world
echo 'Hello, $name'   # Hello, $name
```

`"$@"` is special: it expands to every argument as a separate word, so spaces
survive. Unquoted `$@` splits arguments on whitespace; `"$*"` joins them into
one word.

## Further information

- [Bash manual — Quoting](https://www.gnu.org/software/bash/manual/html_node/Quoting.html)
- [Bash manual — Double Quotes](https://www.gnu.org/software/bash/manual/html_node/Double-Quotes.html)
- [Bash manual — Special Parameters](https://www.gnu.org/software/bash/manual/html_node/Special-Parameters.html)
