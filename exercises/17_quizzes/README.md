# 17 · Quizzes

Three small programs that combine earlier topics: arguments and arithmetic, a
loop with a condition, and string processing with a file.

```bash
order_total() {
  local qty=$1 price=$2 total
  total=$(( qty * price ))
  if (( qty > 10 )); then
    total=$(( total * 9 / 10 ))
  fi
  echo "$total"
}
```

Each exercise has one broken function and a fixed expected output. Read the
tests, then change only the code above the marker.

## Further information

- [Bash manual — Shell Arithmetic](https://www.gnu.org/software/bash/manual/html_node/Shell-Arithmetic.html)
- [Bash manual — Looping Constructs](https://www.gnu.org/software/bash/manual/html_node/Looping-Constructs.html)
- [Bash manual — Shell Parameter Expansion](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html)
