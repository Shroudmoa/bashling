# 13 · Exit status

Every command returns a number: `0` for success, non-zero for failure. The
shell keeps the last one in `$?`.

```bash
grep -q needle file.txt
status=$?               # capture it now
(( status == 0 )) && echo found || echo missing
```

`&&` runs the right side only when the left side succeeds; `||` runs it only
when the left side fails. Read `$?` immediately — the next command replaces it.

## Further information

- [Bash manual — Exit Status](https://www.gnu.org/software/bash/manual/html_node/Exit-Status.html)
- [Bash manual — Lists](https://www.gnu.org/software/bash/manual/html_node/Lists.html)
- [Bash manual — Conditional Constructs](https://www.gnu.org/software/bash/manual/html_node/Conditional-Constructs.html)
