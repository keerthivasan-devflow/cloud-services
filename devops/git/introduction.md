## Centralized Version Control System (CVCS) - SVN (Subversion), CVS(Concurrent Version)

- It is a software development system where a single, central server stores all project files and their version history.
- Developers connect to this central repository to pull and commit changes, using a client-server model.

## Drawbacks of CVCS

- Single Point of Failure: If the central server crashes, no one can access or update the code.
  - CVCS doesn’t allow local commits or offline history browsing
- Requires Constant Network Connectivity: Developers must be online to interact with the repository.
  - Limited Offline Work: You can’t commit or view history without server access.
- Slower Branching/Merging: Compared to distributed systems like Git, branching can be cumbersome

## Distributed Version Control System (DVCS) - Git

- where every developer has a complete local copy of the entire project, including its full history, on their computer. This allows developers to work offline, perform common tasks like committing and branching quickly, and maintain their own private versions of changes.
- Developers can work offline and commit changes locally.

## Set up Git on Cloud Server
- Launch an instance in AWS Cloud - Linux Server
- yum install git -y
- git --version


## Git Commands
- git init (To initialize the local git repository which means make your folder to git folder)
- git status
- git status -s|--short
- git status --long
- git status -b|--branch (often useful with `git status -sb`)
- git status -u OR -uno |-uall|-unormal
- git status --untracked-files OR (--untracked-files=all|no|normal)
  - Where no means hides the untracked files and folders completely only shows the tracked files
  - where normal means shows all the untracked files and folders
  - where all means all untracked files, even those inside untracked directories, are listed individually.
- git status -- index.html
- git status -- src/
- git add filename.txt
- gi add .
- git commit -m "commit message"
- git reset filename.txt
- git restore filename.txt
- git config --global user.name "kvasan1604"
- git config --global user.email "keerthivasan.mani@gmail.com"
- git log
- git log --oneline
- git remote add origin 

## Working on branch
- git branch – View all existing branches
- git branch <branch-name> – Create a new branch
- git checkout <branch-name> – Switch to an existing branch
- git checkout -b <branch-name> – Create and switch to a new branch in one step

## Creating a New Branch from Master, Adding Commits, and Viewing Commit History
- You start on the **master** branch and make three commits:
  - `e137e9b` – first commit  
  - `2624e20` – second commit  
  - `039e898` – third commit  

- Then you create a new branch called **develop**, switch to it, and make two additional commits:
  - Before switching to develop if you do `git log` - (HEAD → master, develop)
  - `b19e592` – fourth commit  
  - `fc33009` – fifth commit  

  The **develop** branch now contains all five commits:
  - `fc33009`, `b19e592`, `039e898`, `2624e20`, `e137e9b`

- If you switch back to **master** and run `git log`, you'll only see the original three commits:
  - `039e898`, `2624e20`, `e137e9b`

- Now, if you make **10 more commits** on the master branch, `git log` will show a total of **13 commits**:
  - The original 3 commits  
  - Plus the 10 new ones  

## Questions

- What is a Centralized Version Control System (CVCS)?  
- What are the limitations of using CVCS?  
- What are the key files and folders inside the `.git` directory?  
  - branches  
  - config  
  - HEAD 
  - hooks  
  - info  
  - objects  
  - refs
- What is the working directory in Git?  
- What is the staging area and how does it function?  
- What are untracked files in Git?  
- How can you undo a mistaken `git add` operation?  
  - `git reset <filename>` to unstage a specific file  
  - `git reset` without a filename to unstage all changes  
- What does `HEAD -> master` signify in Git?  It just tells what current branch is and what was the most recent commit

- If `git log` shows five commits, what does it mean when `origin/master` points to the third commit and `HEAD -> develop` points to the fifth. why so? based on the branch we're working, commit history will be changed and also working directories and files, contents of the files also changed. (Folders virtualization)

- What are two types of git commands?
  - porcelain - readable and formmated for humans - For everyday development, porcelain commands are all you need
  - plumbing - raw, scripting and machine-readable - To build new tools, automation


- To switch to a specific commit, use `git checkout <commit ID>`.  
- If the commit exists on the `master` branch but you're currently on `develop`, trying to checkout using just the commit ID may result in an error unless the commit is reachable from your current branch.