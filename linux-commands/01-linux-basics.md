## cd → Change Directory

1. `cd -` → It works like a toggle between the current and previous directories.
2. `cd .` → Stays at current working directory.
3. `cd ..` → Move to the parent directory.
4. `cd /` → Move to the root directory.
5. `cd ~` → Move to the home directory

## ls → List Directories or Files

Note: In Linux, filenames starting with . are treated as hidden files.

1. `ls` → List all the filenames and directories names w/o any extra info.
2. `ls -l` → List all the files and directories with some info.
3. `ls -a` → List all the files and directories including hidden items.
4. `ls -t` → List all the files or directories by recently modified.
5. `ls -r` → Lists files and directories in reverse order. (Reverse alphabetical order)
6. `ls -R` → Lists files and directories recursively.

## touch → File Creation

1. `touch file.txt` → To create a file.
2. `touch index.html style.css index.js` → To create multiple files at once.
3. `touch /home/keerthi/Documents/notes.txt` → To create a file with a specific path.
4. `touch index{1..5}.html` → It creates 5 files totally like index1.html index2.html and so on.

Note: If file.txt already exists, its access time and modification time are updated to the current time. Its content remains unchanged. Therefore, `touch` does not modify the existing content of a file. It creates the file if it doesn't exist or updates timestamps if it does.

## cat → File Content Reading

1. `cat notes.txt` → To read the file content.
2. `cat variables.txt datatypes.txt` → To read multiple files content.
3. `cat > notes.txt`
4. `cat >> notes.txt` → Append the content without overwriting the exisiting content of a file.
5. `cat file1.txt file2.txt > combined.txt` → Combine multiple files into one file.
6. `cat -n notes.txt` → Displays the file contents with line numbers, including blank lines.
7. `cat -b notes.txt` → Display the line numbers for non-empty lines only.

Note: notes.txt if it doesn't exist, allows manual content entry. To save and exit - press ctrl + D. If the file exists, then it overwrites the existing the content.

## Creating directories

1.  `mkdir project` → To create a directory.
2.  `mkdir project1 project2 project3` → To create multiple directories at once.
3.  `mkdir project{1..5}` → It creates 5 directories totally like project1 project2 and so on.
4.  `mkdir -v project` → It notifies through a message like "mkdir: created directory 'projects'".
5.  `mkdir /home/keerthi/projects` → To create a directory with a specific path.
6.  `mkdir -p parent/child/grandchild` → Creates multiple levels of directories in a single command.
7.  `mkdir -p ~/parent/child/grandchild` → Creates nested directories inside the current user's home directory.
8.

## Octal Representation - Permissions For Files and Directories

Octal Symbolic Meaning
777 rwxrwxrwx Everyone has full permissions
755 rwxr-xr-x Owner has full permissions; others can read and execute
750 rwxr-x--- Owner has full permissions; group can read and execute
700 rwx------ Only owner has full permissions
775 rwxrwxr-x Owner and group have full permissions; others can read and execute
644 rw-r--r-- Owner can read/write; others can only read
600 rw------- Only owner can read and write
555 r-xr-xr-x Everyone can read and execute

## Other Commands

1. `history` → Whatever commands we have run so far, it will list them.
2. `clear`
3. `date` → To check your current date and time in your system.
4. `less filename.txt` → To open a file in editor
   - q → to quit
   - g → beggining of the file
   - G → end of a file

## Copy Files or Directories

1. cp Login.jsx components/
2. cp *.txt notes/

## Remove files

1. `rm file.txt` → To delete a single file.
2. `rm file1.txt file2.txt file3.txt` → To delete multiple files at once.
3. `rm -r components` → To delete a directory along with its files and subfolders recursively.
4. `rm -f file.txt` → To forcefully remove a file without prompting for confirmation and ignores errors for missing files.
5. `rm -rf components` → To forcefull remove a directory and all its contents.
6. `rm -i file.txt` → It prompts a message whether to delete or not.
7. `rm -I file1.txt file2.txt file3.txt` → It prompts a message whether or not to delete multiple files at once.
8. `rm -d emptyfolder` → Removes a empty directory. If the directory contains files or subdirectories, the command will fail.
9. `rm -v file.txt` → To display a message indicating which file was removed.
10. `rm *.txt` → To delete all files whose extensions ends with '.txt'.
11. `rm file*` → To delete all files whose names start with 'file'.
12. `rm file{1..5}.txt`

## Rename or Move Files or Directories

1. mv old.txt new.txt
2. mv oldfolder newfolder

## Temporarily To Move Files And Directories

1. sudo apt install trash-cli
   1. where sudo to makes the user w/ adminitrator privileges
   2. apt → package manager like NPM
   3. install → tells apt to install a package
   4. trash-cli → It's a package name
2. trash-put file.txt
3. trash-rm ".txt" → Permanently deletes all the files w/ .txt from trash
4. trash-rm "reports.docx" → Permanently deletes the reports.docx regardless of original path
5. trash-rm "src/frontend/reports.docx" → It deletes permanently only from the given path
6. trash-list → detailed view of trashed files and folders along - timestamp and original path
7. trash-list | grep "report"
8. trash-empty → deletes everything permanently
9. trash-empty 7 → It permanently deletes the files or folders more than 7 days ago
10. trash-restore → will propmt you to enter a number to restore which file
11. cd var/www/global/ -> trash-restore → This will list only files trashed from this folder and easily restore what you want

## Questions

- If I am in home directory (/) and try to run cd.. - what will happen?
- What is the trick to find the hidden files or directories? it will start with period
- Is there any difference between rmdir and rm -r?
- What is rm -r?
