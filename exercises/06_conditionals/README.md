# 06 · Conditionals

`[ ]` (also spelled `test`) handles numbers and basic strings; `[[ ]]` is the
bash-only string test with safer parsing. `case` is a clean multi-way match:

```bash
if [ "$a" -gt "$b" ]; then
  echo "$a is bigger"
fi

if [[ -z $name ]]; then
  echo "no name"
fi

case $1 in
  start|up) echo starting ;;
  stop|down) echo stopping ;;
  *) echo unknown ;;
esac
```

## Further information

- [Bash manual — Conditional Constructs](https://www.gnu.org/software/bash/manual/html_node/Conditional-Constructs.html)
- [Bash manual — Bash Conditional Expressions](https://www.gnu.org/software/bash/manual/html_node/Bash-Conditional-Expressions.html)
- [Bash manual — Bourne Shell Builtins](https://www.gnu.org/software/bash/manual/html_node/Bourne-Shell-Builtins.html)
