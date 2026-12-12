# 18 · Extras

Four small features that show up in real scripts: environment variables that
reach child processes, brace expansion, process substitution, and here-strings.

```bash
export GREETING=hi          # children can see it
printf '%s\n' file{1..3}    # brace expansion happens before the command
diff <(sort a) <(sort b)    # process substitution as a file argument
read -r key value <<< "a=b" # here-string feeds one line on stdin
```

## Further information

- [Bash manual — Environment](https://www.gnu.org/software/bash/manual/html_node/Environment.html)
- [Bash manual — Brace Expansion](https://www.gnu.org/software/bash/manual/html_node/Brace-Expansion.html)
- [Bash manual — Process Substitution](https://www.gnu.org/software/bash/manual/html_node/Process-Substitution.html)
- [Bash manual — Here Strings](https://www.gnu.org/software/bash/manual/html_node/Here-Strings.html)
