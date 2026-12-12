# 09 · Arrays

An indexed array groups many values under one name:

```bash
names=(ada bob)
names+=(zoe)                 # append one element
echo "${#names[@]}"          # 3 — number of elements
printf '%s\n' "${names[@]}"  # one line per element
```

`"${names[@]}"` expands to separate words; `"${names[*]}"` joins them with the
first character of `IFS`. An associative array (`declare -A`) maps string keys
to values: `capitals[de]=Berlin`.

## Further information

- [Bash manual — Arrays](https://www.gnu.org/software/bash/manual/html_node/Arrays.html)
- [Bash manual — Shell Parameter Expansion](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html)
- [Bash manual — Bash Builtins](https://www.gnu.org/software/bash/manual/html_node/Bash-Builtins.html)
