## echo - STDIN | STDOUT | STDERR

- Example → `echo "Hello Keerthivasan!"`
- Example → `echo "Hello World!" > hello.txt`
- Example → `echo "I am going to learn shell scripting" >> hello.txt`

If there is no such file in the current working directory, it will create a new file named "hello.txt" and write the content into it. If the file already exists, it will overwrite the existing content.

- The greater-than symbol (`>`) represents redirection and overwriting.
- The double greater-than symbol (`>>`) appends the content to a new line in the file.

- `cat < hello1.txt > hello2.txt` - The less-than symbol (`<`) indicates standard input.
- Explanation: It reads the content from "hello1.txt", passes it to the `cat` command, and then redirects the output to "hello2.txt".

- `ls /fake/dir` - Output: cannot access '/fake/dir' : No such file or directory
- `ls /fake/dir > output.txt` - A file named "output.txt" may be created, but it will contain no content.

## To redirect the error message to a file, use the numerical representation of stdin, stdout, and stderr.

- Example:

  - step 1 → `ls /fake/dir 2> output.txt`
  - step 2 → `cat output.txt`
  - Output: ls: cannot access '/fake/dir' : No such file or directory

- Example:  
  If there is any error message while executing Linux commands and you want to ignore it without storing it anywhere, use:  
  `ls /fake/dir 2> /dev/null`

## Pipe

- Example
  - step 1 → `ls -la /etc` lists all files and directories, including hidden ones, in the `/etc` directory.
  - step 2 → `ls -la /etc | less` opens the output in a scrollable viewer where you can search through the content.
  - step 3 → Typing `/group` highlights all entries containing the word 'group'.
  - step 4 → Typing `/cloud` shows a 'pattern not found' message if no match is found.
  - step 5 → Pressing `q` exits the less viewer.

### tee – What’s the difference between these two commands?

- The `tee` → used to split the output of a program so that it can be both displayed on the terminal and written to a file simultaneously.
- command 1 → `ls -la /etc > output.txt` - This redirects the output to `output.txt` and does not display it on the terminal.
- command 2 → `ls -la /etc | tee output.txt` - This displays the output on the terminal and writes it to `output.txt`.

### env | printenv

- Both commands are used to display environment variables as key-value pairs.

### export and unset

1. `export name="kvasan"` → sets an environment variable
2. `env` → Lists all currently available environment variables.
3. `echo "Hello $name, how are you?"`
4. `unset name` → Removes the `name` environment variable.

### grep - To add a regular expression for powerful search

1. `grep "Keerthi" hello.txt` → Searches for the word "Keerthi" in the file hello.txt
2. `grep -i "Keerthi" hello.txt` → Searches for "Keerthi" in hello.txt while ignoring case differences
3. `grep -l "Keerthi" file1.txt file2.txt file3.txt` → Lists the files among file1.txt, file2.txt, and file3.txt that contain "Keerthi"
4. `grep -i -w "Keerthi" file.txt` → To search for exactly "Keerthi" as a whole word
5. `grep "[A-Z]*" file.txt` → To search for only capital letters

## sed - Find and Replace

1. `sed "s/is/IS/g" file.txt` - s means substitute, is (source) and IS (destination)

## awk

1. `awk '(print)' employee.txt`
2. `awk '/sales/ (print $1 $3)' employee.txt`

## head and tail - By default it shows only first 10 records for head and last 10 records for tail

1. `head /var/etc/system/logs`
2. `tail /var/etc/system/logs `
3. `head -n -4 /var/etc/system/logs`
4. `tail -f` → To check for live logs
5. `head -n 45 filename | tail -n 15`

## vi/vim command

1. `vi hello.txt`
2. To insert data → press `i`
3. To exit → press esc or `:q `

- In case if you press q without saving the content, then you can give q! to quit without saving a file after updation

4. To save → press `:w`
5. Move the cursor and press `d two times`
6. To delete file itself → press `:%d`
7. To delete two/three/four line → press `:2d` | press `:3d` | press `:4d`

## sort - Either ascending or descending order

1. `sort new.txt`
2. `sort -r new.txt `
3. `ls -l | sort` → This will not sort the files with their names, rather it arranges based on file size

## uniq

1. `uniq new.txt`
2. `uniq -c new.txt`

- step 1 → `red, red, green, green, green, blue, blue, blue, black`
- step 2 → `red(2) | green(3) | blue(3) | black(1)`

3. `uniq -d new.txt` → whichever value is duplicated then print only those values

- Example
  - step 1 → `red, red, green, green, green, blue, blue, blue, red, red, red`
  - step 2 → `red(2) | green(3) | blue(3) | red(3)`

4. `sort new.txt | uniq -c` → red(5) | green(3) | blue(3)

## wc - Word Count

1. `wc new.txt` - 14 12 71 (approximately given)
   - 14 - represents no.of.lines
   - 12 - represents no.of.words
   - 71 - represents the no.of.bytes
2. `wc -l -c -w new.txt`

## Questions

1. What are stdin (0), stdout (1), and stderr (2)?
2. What is /dev/null?
3. What is /bin/bash? It indicates which shell executes the commands in a script
4. Are environment variables the same for all users? Definitely not!
5. What is `find` command?
6. What is the full form of `grep`? Global Regular Expression Print
