# 07 · Loops

Bash has four looping forms. The plain `for` walks over a list of words:

```bash
for fruit in apple pear; do
  echo "$fruit"
done
```

The C-style `for (( ... ))` counts with arithmetic, `while` repeats as long as a
condition succeeds, and `until` repeats until it succeeds.

```bash
while (( n > 0 )); do
  echo "$n"
  n=$(( n - 1 ))
done
```

## Further information

- [Bash manual — Looping Constructs](https://www.gnu.org/software/bash/manual/html_node/Looping-Constructs.html)
- [Bash manual — Arithmetic Evaluation](https://www.gnu.org/software/bash/manual/html_node/Arithmetic-Evaluation.html)
- [Bash manual — Shell Arithmetic](https://www.gnu.org/software/bash/manual/html_node/Shell-Arithmetic.html)
