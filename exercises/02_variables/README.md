# 02 · Variables

A bash variable is a name and a string. Assignment has **no spaces** around
`=`:

```bash
name="bashling"      # right
name = "bashling"    # runs a command called `name` — wrong
```

Read it back with `$name` or `${name}`. Use braces when the name touches other
text: `"${name}_rules"`.

Command substitution captures a command's output as a string:

```bash
now=$(date +%H:%M)
```

`${VAR:-fallback}` uses `fallback` when `VAR` is unset **or empty**, without an
`if`.

## Further information

- [Bash manual — Shell Parameters](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameters.html)
- [Bash manual — Shell Parameter Expansion](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html)
- [Bash manual — Command Substitution](https://www.gnu.org/software/bash/manual/html_node/Command-Substitution.html)
