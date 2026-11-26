## 'echo' Statement

- The `echo` command is generally used to print output to the terminal.
- It preserves spaces between words in the output.
- The `echo` command can be used with or without double quotes. However, using quotes is strongly recommended for safer execution.
- For example, `echo "Hello   World!"` preserves multiple spaces between words, whereas `echo Hello    World` collapses multiple spaces into a single space because the shell treats them as argument separators.
- Using `echo` without quotes is acceptable for simple text.
- `echo` will take any number of parameters. A variable can only hold one value, so a string with spaces must be quoted so that the shell knows to treat it all as one.

## Special Case: `echo Hello * World!` → Note that here 'echo' defined without double quotes

- This is a wildcard character (glob pattern) in Bash. Before executing echo, Bash expands \* into the names of all non-hidden files and directories in the current directory.
- Important: If there are no matching files, Bash's default behavior is to leave \* unchanged.
- To print the literal \*, use quotes or an escape character

```sh
echo "Hello * World"
echo Hello \* World
```

## Datatypes

- Bash does not support floating-point arithmetic natively. For such operations, consider using external tools like bc or awk.
- You'll be able to declare floating-point number but arithmetic operation cannot be performed.
