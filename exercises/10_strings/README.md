# 10 · Strings

Bash strings are sequences of characters, and parameter expansion can inspect
and transform them without external tools:

```bash
s="Bash Rocks"
echo "${#s}"        # length
echo "${s:0:4}"     # slice: offset 0, length 4
echo "${s,,}"       # lowercase
echo "${s// /-}"    # replace every space
```

Offsets are zero-based; `${s: -3}` (note the space) takes the last three
characters. Case conversion, replacement and suffix removal (`${s%.txt}`)
all happen in the shell itself.

## Further information

- [Bash manual — Shell Parameter Expansion](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html)
- [Bash manual — Shell Parameters](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameters.html)
- [Bash manual — Quoting](https://www.gnu.org/software/bash/manual/html_node/Quoting.html)
