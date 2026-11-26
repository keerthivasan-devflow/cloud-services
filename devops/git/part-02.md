




- What is the issue with `git commit -a -m "commit message"` - It will add and commit at onces
  - This will work only for already tracked files and folders only but not for untracked one.


- Fast forware merge
- merge - conflict
- rebase
- cherry pick

- You start on the **master** branch and make three commits:
  - `e137e9b` – first commit  
  - `2624e20` – second commit   

- Then you create a new branch called **develop**, switch to it, and make two additional commits:
  - `039e898` – third commit 
  - `b19e592` – fourth commit  
  - If you run `git log`
    - `e137e9b` – first commit  
    - `2624e20` – second commit  
    - `039e898` – third commit 
    - `b19e592` – fourth commit

## Simple Fast-Forwarded Merge Concept
- git checkout master
- git log (only first two commits)
- git merge develop (now master will be merged with develop branch)
- git log (you will have all the commits including from develop branch)

Note → Before switching to develop if you do `git log` - (HEAD → master, develop)