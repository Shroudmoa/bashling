# 11 · Arithmetic

`$(( ))` evaluates an expression and expands to its value, while `(( ))`
evaluates it as a command and returns success when the result is non-zero:

```bash
a=7
echo "$(( a / 2 ))"     # 3 — integer division
(( a % 2 == 1 )) && echo odd
(( a += 1 ))            # increment in place, no $ needed
```

Bash arithmetic is integer-only. Inside `(( ))` the `$` is optional. Prefer
`i += 1` over a bare `((i++))` under `set -e`: post-incrementing 0 returns a
failure status.

## Further information

- [Bash manual — Arithmetic Expansion](https://www.gnu.org/software/bash/manual/html_node/Arithmetic-Expansion.html)
- [Bash manual — Shell Arithmetic](https://www.gnu.org/software/bash/manual/html_node/Shell-Arithmetic.html)
- [Bash manual — Looping Constructs](https://www.gnu.org/software/bash/manual/html_node/Looping-Constructs.html)
