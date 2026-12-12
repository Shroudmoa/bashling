# 15 · Globbing

The shell expands patterns before a command runs: `*.txt` becomes the matching
filenames, sorted in glob order.

```bash
for f in *.txt; do
  printf '%s\n' "$f"
done
```

If nothing matches, the pattern stays literal — the loop would see the string
`*.txt`. Turn on `nullglob` so it expands to nothing instead:

```bash
shopt -s nullglob
```

Save and restore the setting with `shopt -p nullglob` when you only want the
change inside one function.

## Further information

- [Bash manual — Globbing](https://www.gnu.org/software/bash/manual/html_node/Globbing.html)
- [Bash manual — Pattern Matching](https://www.gnu.org/software/bash/manual/html_node/Pattern-Matching.html)
- [Bash manual — The Shopt Builtin](https://www.gnu.org/software/bash/manual/html_node/The-Shopt-Builtin.html)
