# 12 · Redirection

Every process has three standard streams: stdin (0), stdout (1) and stderr
(2). Redirection rewires them for a single command:

```bash
echo hello > out.log      # stdout to a file, truncating it
echo more >> out.log      # append instead
echo oops >&2             # send stdout onto stderr
command 2> err.log        # stderr to a file
```

A pipe (`|`) connects the stdout of the left command to the stdin of the
right one. A here-document (`<<EOF`) feeds the following lines to a command's
stdin: `<<'EOF'` keeps them literal, while `<<EOF` expands `$variables`.

## Further information

- [Bash manual — Redirections](https://www.gnu.org/software/bash/manual/html_node/Redirections.html)
- [Bash manual — Pipelines](https://www.gnu.org/software/bash/manual/html_node/Pipelines.html)
- [Bash manual — Here Documents](https://www.gnu.org/software/bash/manual/html_node/Here-Documents.html)
