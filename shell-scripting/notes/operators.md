## Operators in Shell Scripting

## 1. Assignment Operator

```sh
num1=10
num2=20
num3=$num2 # Note: While assigning the value of another variable, use `$` before the variable name.
```

## 2. Relational Operators

| Operator | Explanantion                  |
| -------- | ----------------------------- |
| `-eq`    | Equal to                      |
| `-ne`    | Not equal to                  |
| `-gt`    | Greater than                  |
| `-lt`    | Less than                     |
| `-ge`    | Greater than or equal to      |
| `-le`    | Less than or equal to         |
| `==`     | Equal to (inside `(( ))`)     |
| `!=`     | Not equal to (inside `(( ))`) |


## 3. String Operators

String operators are used to compare strings and check whether a string is empty or non-empty.


| Operator | Meaning                                      |
| -------- | -------------------------------------------- |
| `==`     | Checks whether two strings are equal         |
| `!=`     | Checks whether two strings are not equal     |
| `-z`     | Checks whether the string length is zero     |
| `-n`     | Checks whether the string length is non-zero |

**Example 1**

```sh
str=""

if [[ -z $str ]]; then
    echo "String is empty"
else
    echo "String is not empty"
fi
```
**Example 2**
if([$text]) it means if any string is exist then if block otherwise else block will be executed.
```sh
str="Hello"

if [[ $str ]]; then
    echo "String exists"
else
    echo "String is empty"
fi
```



## 4. File Operators

File operators are used to check file properties, permissions, and existence.

| Operator | Meaning                                                          |
| -------- | ---------------------------------------------------------------- |
| `-d`     | Checks whether the given path is a directory                     |
| `-f`     | Checks whether the given path is a regular file                  |
| `-r`     | Checks whether the file is readable                              |
| `-w`     | Checks whether the file is writable                              |
| `-x`     | Checks whether the file is executable                            |
| `-s`     | Checks whether the file exists and its size is greater than zero |
| `-e`     | Checks whether the given path exists                             |

**One important distinction:** `==`, `!=`, `-gt`, etc. are used in different contexts. For example, `-gt` is used for numeric comparisons inside `[ ]` or `[[ ]]`, whereas `>` has a different meaning in shell syntax.