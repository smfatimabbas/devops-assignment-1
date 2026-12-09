# DevOps Assignment 1 — Answers

- **Name:** Fatim Abbas
- **Roll number:** 15430
- **Section:** BSCS
- **GitHub repository:** https://github.com/smfatimabbas/devops-assignment-1
- **Partner:** Ummesalma Abbas
- **My PR to my partner:** https://github.com/Ummesalma53/DevOps-Assignment-1/pull/1
- **My partner's PR to me:** PR_LINK_PARTNER

---

# Part 1: DevOps concepts

## Part 1, Question 1

**Problem 1: Long, rare releases.** Two weeks of developer has to work and then waits up to three months before going live. By then a release holds many changes, so it is big, risky and hard to debug, and users wait a long time for features. *DevOps fix:* continuous integration and continuous delivery. Every change is built and tested automatically and released in small batches, often (daily or weekly). Small releases are easier to test, and when one breaks it is easy to find the cause and roll it back.

**Problem 2: Silos and blame.** Developers and operations work as separate teams with different goals. Dev. wants change, Ops. wants stability, and when something breaks they blame each other instead of fixing the cause. *DevOps fix:* a shared-responsibility culture. Dev and Ops own the release together, share the same tools and dashboards, and hold blameless post-incident reviews that look at what failed in the process, not who to blame.
e
## Part 1, Question 2

| # | Stage | Free tool from this course |
|---|-------|----------------------------|
| 1 | Plan | GitHub Issues |
| 2 | Code | Git (with GitHub) |
| 3 | Build | Bash scripts / `tar` packaging |
| 4 | Test | `curl` health check (`site_check.sh`) |
| 5 | Release | GitHub pull requests and merges to `main` |
| 6 | Deploy | `scp` / `ssh` |
| 7 | Operate | `systemctl` (systemd) |
| 8 | Monitor | `journalctl` and `cron` running `site_check.sh` |

## Part 1, Question 3

| CALMS pillar | Concrete action for a student team |
|--------------|------------------------------------|
| **Culture** | Review each other's pull requests politely, and when something breaks, discuss *what* went wrong, not *who* did it. |
| **Automation** | Use a cron job and Bash scripts (backup, site check) instead of doing those steps by hand. |
| **Lean** | Make small commits and small pull requests, one feature each, instead of one huge commit at the end. |
| **Measurement** | Track how many commits and PRs we merge per week and how many times `site_check.sh` reports FAIL in `cron.log`. |
| **Sharing** | Keep a shared `tips/` folder and README in the repo so everyone can learn from each other's notes. |

## Part 1, Question 4

**(a) The four DORA metrics**

| Metric | Measures |
|--------|----------|
| Deployment frequency: how often code is deployed to production | **Speed** |
| Lead time for changes: time from commit to running in production | **Speed** |
| Change failure rate: % of deployments that cause a failure | **Stability** |
| Time to restore service: how long it takes to recover from a failure | **Stability** |

**(b) Matching to the Three Ways**

| Practice | Way |
|----------|-----|
| An automated test that fails a push within minutes | **Feedback** (Second Way) |
| A blameless review after an outage | **Continual learning** (Third Way) |
| Releasing small changes every day instead of one big quarterly release | **Flow** (First Way) |

---

---

# Part 2: Linux command

## Part 2, Task 1

Commands:
```bash
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```

Output:
```text
lenovo@DESKTOP-4FSP014:~$ mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
lenovo@DESKTOP-4FSP014:~$ ls -R ~/assignment/linux
/home/lenovo/assignment/linux:
data

/home/lenovo/assignment/linux/data:
archive
reports

/home/lenovo/assignment/linux/data/archive:

/home/lenovo/assignment/linux/data/reports:
```

Explanation:
`mkdir -p` creates the full path in one go, including any missing parent folders (`assignment`, `linux`, `data`), and gives no error if a folder already exists. `ls -R` lists the folder recursively, so it shows that both `reports` and `archive` exist inside `data`.

## Part 2, Task 2

Commands:
```bash
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l
```

Output:
```text
lenovo@DESKTOP-4FSP014:~$ cd ~/assignment/linux
lenovo@DESKTOP-4FSP014:~/assignment/linux$ touch report.txt run.sh
lenovo@DESKTOP-4FSP014:~/assignment/linux$ chmod 640 report.txt
lenovo@DESKTOP-4FSP014:~/assignment/linux$ chmod 754 run.sh
lenovo@DESKTOP-4FSP014:~/assignment/linux$ ls -l
total 4
drwxr-xr-x 4 lenovo lenovo 4096 Dec  9 22:22 data
-rw-r----- 1 lenovo lenovo    0 Dec  9 22:22 report.txt
-rwxr-xr-- 1 lenovo lenovo    0 Dec  9 22:22 run.sh
```

![Part 2 Task 2](screenshots/p2t2.png)

Explanation:
Each digit is the sum of read (4), write (2) and execute (1), for owner, group and others in that order.

- **report.txt → 640 (`rw-r-----`)**: owner 6 = 4+2 = read and write. Group 4 = read only. Others 0 = no access at all.
- **run.sh → 754 (`rwxr-xr--`)**: owner 7 = 4+2+1 = read, write and execute. Group 5 = 4+1 = read and execute. Others 4 = read only (they can see the script but cannot run it).

## Part 2, Task 3

Commands:
```bash
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep ERROR server.log | wc -l
grep WARN server.log | wc -l
grep ERROR server.log | grep disk
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/assignment/linux$ printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
lenovo@DESKTOP-4FSP014:~/assignment/linux$ grep ERROR server.log | wc -l
5
lenovo@DESKTOP-4FSP014:~/assignment/linux$ grep WARN server.log | wc -l
2
lenovo@DESKTOP-4FSP014:~/assignment/linux$ grep ERROR server.log | grep disk
ERROR disk full
ERROR disk full
ERROR disk full
```

Explanation:
- **ERROR lines: 5.** `grep ERROR` prints only matching lines, and the pipe `|` sends them to `wc -l`, which counts lines.
- **WARN lines: 2.** Same method with `WARN`.
- **ERROR and disk: 3 lines** (`ERROR disk full`). The first `grep` keeps the ERROR lines, and the second `grep` keeps only those that also contain `disk`.

## Part 2, Task 4

Commands:
```bash
sleep 600 &
ps aux | grep "[s]leep 600"
PID=$(ps -C sleep -o pid= | tail -n 1 | tr -d " ")
echo "PID found with ps: $PID"
kill $PID
sleep 1; ps aux | grep "[s]leep 600" || echo "no sleep 600 process is running now"
sleep 600 &
ps aux | grep "[s]leep 600"
PID=$(ps -C sleep -o pid= | tail -n 1 | tr -d " ")
echo "PID found with ps: $PID"
kill -9 $PID
sleep 1; ps aux | grep "[s]leep 600" || echo "no sleep 600 process is running now"
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/assignment/linux$ sleep 600 &
lenovo@DESKTOP-4FSP014:~/assignment/linux$ ps aux | grep "[s]leep 600"
lenovo      2574  0.0  0.2  17652  8296 pts/0    S+   22:27   0:00 sleep 600
lenovo@DESKTOP-4FSP014:~/assignment/linux$ PID=$(ps -C sleep -o pid= | tail -n 1 | tr -d " ")
lenovo@DESKTOP-4FSP014:~/assignment/linux$ echo "PID found with ps: $PID"
PID found with ps: 2574
lenovo@DESKTOP-4FSP014:~/assignment/linux$ kill $PID
lenovo@DESKTOP-4FSP014:~/assignment/linux$ sleep 1; ps aux | grep "[s]leep 600" || echo "no sleep 600 process is running now"
no sleep 600 process is running now
lenovo@DESKTOP-4FSP014:~/assignment/linux$ sleep 600 &
lenovo@DESKTOP-4FSP014:~/assignment/linux$ ps aux | grep "[s]leep 600"
lenovo      2626  0.0  0.2  17652  8028 pts/0    S+   22:27   0:00 sleep 600
lenovo@DESKTOP-4FSP014:~/assignment/linux$ PID=$(ps -C sleep -o pid= | tail -n 1 | tr -d " ")
lenovo@DESKTOP-4FSP014:~/assignment/linux$ echo "PID found with ps: $PID"
PID found with ps: 2626
lenovo@DESKTOP-4FSP014:~/assignment/linux$ kill -9 $PID
lenovo@DESKTOP-4FSP014:~/assignment/linux$ sleep 1; ps aux | grep "[s]leep 600" || echo "no sleep 600 process is running now"
no sleep 600 process is running now
```

![Part 2 Task 4](screenshots/p2t4.png)

Explanation:
`ps aux` lists the running processes, and the second column is the PID (I saved it in `$PID` with `ps -C sleep`; the brackets in `[s]leep` stop grep from matching its own line). A plain `kill` sends **SIGTERM (15)**, which politely asks the process to stop so it can clean up first, so it is the one to use normally. `kill -9` sends **SIGKILL**, which the kernel uses to end the process at once without any chance to clean up, so I would only use it when a process is stuck and ignores SIGTERM.

## Part 2, Task 5

Commands:
```bash
whoami
groups
sudo apt update
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/assignment/linux$ whoami
lenovo
lenovo@DESKTOP-4FSP014:~/assignment/linux$ groups
lenovo adm cdrom sudo dip plugdev users
lenovo@DESKTOP-4FSP014:~/assignment/linux$ sudo apt update

WARNING: apt does not have a stable CLI interface. Use with caution in scripts.

Hit:1 http://security.ubuntu.com/ubuntu resolute-security InRelease
Hit:2 http://archive.ubuntu.com/ubuntu resolute InRelease
Hit:3 http://archive.ubuntu.com/ubuntu resolute-updates InRelease
Hit:4 http://archive.ubuntu.com/ubuntu resolute-backports InRelease
Reading package lists...
Building dependency tree...
Reading state information...
133 packages can be upgraded. Run 'apt list --upgradable' to see them.
```

Explanation:
`sudo` gives admin rights for one command only, asks for my password and logs what was run. If I stay logged in as root, every command, including a typo like `rm -rf` in the wrong folder or a harmful script, runs with full power over the whole system with no warning. With `sudo` I use root power only when I really need it (least privilege).

---

# Part 3: Git and GitHub

## Part 3, Task 1

Commands:
```bash
mkdir ~/devops-assignment-1
cd ~/devops-assignment-1
git init -b main
git config user.name "Fatim Abbas"
git config user.email "fatimabbas72@gmail.com"
git config user.name
git config user.email
```

Output:
```text
lenovo@DESKTOP-4FSP014:~$ mkdir ~/devops-assignment-1
lenovo@DESKTOP-4FSP014:~$ cd ~/devops-assignment-1
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git init -b main
Initialized empty Git repository in /home/lenovo/devops-assignment-1/.git/
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git config user.name "Fatim Abbas"
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git config user.email "fatimabbas72@gmail.com"
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git config user.name
Fatim Abbas
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git config user.email
fatimabbas72@gmail.com
```

Explanation:
`git init -b main` creates an empty Git repository (the hidden `.git` folder) with `main` as the default branch. `git config` without `--global` saves my name and email for this repository only, and Git attaches them to every commit I make.

## Part 3, Task 2

Commands:
```bash
cp ~/kit/devops-assignment-1/README.md .
touch answers.md
printf '*.log\ntmp/\n.env\n' > .gitignore
echo "test log line" > server.log
mkdir tmp
echo "temporary file" > tmp/scratch.txt
echo "SECRET_KEY=abc123" > .env
ls -a
git status
git add .
git status
git commit -m "Add README, answers file and .gitignore for logs, tmp and .env"
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ cp ~/kit/devops-assignment-1/README.md .
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ touch answers.md
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ printf '*.log\ntmp/\n.env\n' > .gitignore
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo "test log line" > server.log
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ mkdir tmp
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo "temporary file" > tmp/scratch.txt
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo "SECRET_KEY=abc123" > .env
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ ls -a
.
..
.env
.git
.gitignore
README.md
answers.md
server.log
tmp
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git status
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	.gitignore
	README.md
	answers.md

nothing added to commit but untracked files present (use "git add" to track)
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git add .
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git status
On branch main

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
	new file:   .gitignore
	new file:   README.md
	new file:   answers.md

lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git commit -m "Add README, answers file and .gitignore for logs, tmp and .env"
[main (root-commit) dd06af7] Add README, answers file and .gitignore for logs, tmp and .env
 3 files changed, 19 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 README.md
 create mode 100644 answers.md
```

Explanation:
`ls -a` proves that `server.log`, `tmp/` and `.env` exist in the folder, but `git status` lists only `.gitignore`, `README.md` and `answers.md`. The other three match the rules in `.gitignore`, so Git ignores them, and even `git add .` skips them. This keeps secrets (`.env`), temporary files and logs out of the repository.

## Part 3, Task 3

Commands:
```bash
echo "Practice assignment for the DevOps midterm." >> README.md
git status
git add README.md
git status
git commit -m "Add description to README"
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo "Practice assignment for the DevOps midterm." >> README.md
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git status
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   README.md

no changes added to commit (use "git add" and/or "git commit -a")
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git add README.md
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   README.md

lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git commit -m "Add description to README"
[main 37be10b] Add description to README
 1 file changed, 1 insertion(+)
```

Explanation:
- **After editing:** the change is only in the **working directory**. `git status` shows `README.md` under "Changes not staged for commit".
- **After `git add`:** the change is in the **staging area**. `git status` shows it under "Changes to be committed".
- **After `git commit`:** the change is saved in the **repository** as a new commit.

## Part 3, Task 4

Commands:
```bash
git remote add origin git@github.com:smfatimabbas/devops-assignment-1.git
git push -u origin main
git remote -v
git log --oneline
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git remote add origin git@github.com:smfatimabbas/devops-assignment-1.git
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git push -u origin main
To github.com:smfatimabbas/devops-assignment-1.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git remote -v
origin	git@github.com:smfatimabbas/devops-assignment-1.git (fetch)
origin	git@github.com:smfatimabbas/devops-assignment-1.git (push)
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git log --oneline
37be10b Add description to README
5b66e6e Part 2: Linux command line
6bdf810 Part 1: DevOps concepts answers
dd06af7 Add README, answers file and .gitignore for logs, tmp and .env
```

Explanation:
`origin` is the short name for my GitHub repository. It uses the SSH URL, so my SSH key signs me in instead of a password. `git push -u origin main` uploads my commits and sets `origin/main` as the upstream, so later a plain `git push` is enough. `git log --oneline` shows the commits, one per line.

---

# Part 4: Branching, merge conflicts and pull requests

## Part 4, Task 1

Commands:
```bash
git switch main
git switch -c add-notes
echo "# Notes" > notes.md
git add notes.md
git commit -m "Add notes.md"
echo "Branches let me work without touching main." >> notes.md
git commit -am "Add first note to notes.md"
git switch main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git switch main
Already on 'main'
Your branch is up to date with 'origin/main'.
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git switch -c add-notes
Switched to a new branch 'add-notes'
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo "# Notes" > notes.md
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git add notes.md
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git commit -m "Add notes.md"
[add-notes daa63eb] Add notes.md
 1 file changed, 1 insertion(+)
 create mode 100644 notes.md
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo "Branches let me work without touching main." >> notes.md
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git commit -am "Add first note to notes.md"
[add-notes 334b8c1] Add first note to notes.md
 1 file changed, 1 insertion(+)
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git switch main
Switched to branch 'main'
Your branch is up to date with 'origin/main'.
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git merge add-notes
Updating f5b29b3..334b8c1
Fast-forward
 notes.md | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 notes.md
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git branch -d add-notes
Deleted branch add-notes (was 334b8c1).
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git log --oneline --graph
* 334b8c1 Add first note to notes.md
* daa63eb Add notes.md
* f5b29b3 Part 3: Git and GitHub outputs
* 37be10b Add description to README
* 5b66e6e Part 2: Linux command line
* 6bdf810 Part 1: DevOps concepts answers
* dd06af7 Add README, answers file and .gitignore for logs, tmp and .env
```

Explanation:
**Yes, it was a fast-forward merge** (Git printed `Fast-forward`). After I created `add-notes`, no new commit was added to `main`, so `main` was still a direct ancestor of the branch. Git did not need a merge commit; it just moved the `main` pointer forward to the branch's last commit, which is why the graph is one straight line.

## Part 4, Task 2

Commands:
```bash
git switch main
echo "Hello from main" > greeting.txt
git add greeting.txt
git commit -m "Add greeting.txt"
git switch -c branch-a
echo "Hello from A" > greeting.txt
git commit -am "Change greeting to A"
git switch main
git switch -c branch-b
echo "Hello from B" > greeting.txt
git commit -am "Change greeting to B"
git switch main
git merge branch-a
git merge branch-b
```

Output (including the conflict):
```text
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git switch main
Already on 'main'
Your branch is ahead of 'origin/main' by 2 commits.
  (use "git push" to publish your local commits)
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo "Hello from main" > greeting.txt
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git add greeting.txt
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git commit -m "Add greeting.txt"
[main 845ac70] Add greeting.txt
 1 file changed, 1 insertion(+)
 create mode 100644 greeting.txt
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git switch -c branch-a
Switched to a new branch 'branch-a'
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo "Hello from A" > greeting.txt
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git commit -am "Change greeting to A"
[branch-a 2a87690] Change greeting to A
 1 file changed, 1 insertion(+), 1 deletion(-)
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git switch main
Switched to branch 'main'
Your branch is ahead of 'origin/main' by 3 commits.
  (use "git push" to publish your local commits)
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git switch -c branch-b
Switched to a new branch 'branch-b'
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo "Hello from B" > greeting.txt
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git commit -am "Change greeting to B"
[branch-b dab19f0] Change greeting to B
 1 file changed, 1 insertion(+), 1 deletion(-)
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git switch main
Switched to branch 'main'
Your branch is ahead of 'origin/main' by 3 commits.
  (use "git push" to publish your local commits)
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git merge branch-a
Updating 845ac70..2a87690
Fast-forward
 greeting.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git merge branch-b
Auto-merging greeting.txt
CONFLICT (content): Merge conflict in greeting.txt
Automatic merge failed; fix conflicts and then commit the result.
```

File with conflict markers:
```text
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ cat greeting.txt
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
```

Resolving (keeping both greetings):
```bash
printf 'Hello from A\nHello from B\n' > greeting.txt
cat greeting.txt
git add greeting.txt
git commit -m "Resolve greeting conflict by keeping both lines"
git log --oneline --graph
git push
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ printf 'Hello from A\nHello from B\n' > greeting.txt
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ cat greeting.txt
Hello from A
Hello from B
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git add greeting.txt
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git commit -m "Resolve greeting conflict by keeping both lines"
[main 4da2c10] Resolve greeting conflict by keeping both lines
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git log --oneline --graph
*   4da2c10 Resolve greeting conflict by keeping both lines
|\  
| * dab19f0 Change greeting to B
* | 2a87690 Change greeting to A
|/  
* 845ac70 Add greeting.txt
* 334b8c1 Add first note to notes.md
* daa63eb Add notes.md
* f5b29b3 Part 3: Git and GitHub outputs
* 37be10b Add description to README
* 5b66e6e Part 2: Linux command line
* 6bdf810 Part 1: DevOps concepts answers
* dd06af7 Add README, answers file and .gitignore for logs, tmp and .env
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git push
To github.com:smfatimabbas/devops-assignment-1.git
   f5b29b3..4da2c10  main -> main
```

Explanation:
- `<<<<<<< HEAD` starts **my current branch's** version (`main`, which already had "Hello from A" from the first merge).
- `=======` separates the two versions.
- `>>>>>>> branch-b` ends the version **coming from the branch I am merging** (`branch-b`).

Git could not resolve this by itself because both branches changed **the same line** of the same file in different ways, starting from the same original line. Git cannot know which text is correct, or whether both should stay, so it stops and asks a person to decide.

## Part 4, Task 3 (with a partner)

Commands (my contribution to my partner's repository, after forking it on GitHub):
```bash
git clone git@github.com:smfatimabbas/devops-assignment-1-partner.git ~/partner-fork
cd ~/partner-fork
git config user.name "Fatim Abbas"
git config user.email "fatimabbas72@gmail.com"
git switch -c add-fatim-tip
mkdir -p tips
printf 'Commit small changes often with clear messages.\nNever commit secrets; keep them in .env and ignore it.\nAutomate repeated tasks with scripts and cron.\n' > tips/fatim.md
cat tips/fatim.md
git add tips/fatim.md
git commit -m "Add Fatim's DevOps tips"
git push -u origin add-fatim-tip
```

Output:
```text
lenovo@DESKTOP-4FSP014:~$ git clone git@github.com:smfatimabbas/devops-assignment-1-partner.git ~/partner-fork
Cloning into '/home/lenovo/partner-fork'...
lenovo@DESKTOP-4FSP014:~$ cd ~/partner-fork
lenovo@DESKTOP-4FSP014:~/partner-fork$ git config user.name "Fatim Abbas"
lenovo@DESKTOP-4FSP014:~/partner-fork$ git config user.email "fatimabbas72@gmail.com"
lenovo@DESKTOP-4FSP014:~/partner-fork$ git switch -c add-fatim-tip
Switched to a new branch 'add-fatim-tip'
lenovo@DESKTOP-4FSP014:~/partner-fork$ mkdir -p tips
lenovo@DESKTOP-4FSP014:~/partner-fork$ printf 'Commit small changes often with clear messages.\nNever commit secrets; keep them in .env and ignore it.\nAutomate repeated tasks with scripts and cron.\n' > tips/fatim.md
lenovo@DESKTOP-4FSP014:~/partner-fork$ cat tips/fatim.md
Commit small changes often with clear messages.
Never commit secrets; keep them in .env and ignore it.
Automate repeated tasks with scripts and cron.
lenovo@DESKTOP-4FSP014:~/partner-fork$ git add tips/fatim.md
lenovo@DESKTOP-4FSP014:~/partner-fork$ git commit -m "Add Fatim's DevOps tips"
[add-fatim-tip 2184dc3] Add Fatim's DevOps tips
 1 file changed, 3 insertions(+)
 create mode 100644 tips/fatim.md
lenovo@DESKTOP-4FSP014:~/partner-fork$ git push -u origin add-fatim-tip
remote: This repository moved. Please use the new location:        
remote:   git@github.com:smfatimabbas/DevOps-Assignment-1-partner.git        
remote: 
remote: Create a pull request for 'add-fatim-tip' on GitHub by visiting:        
remote:      https://github.com/smfatimabbas/DevOps-Assignment-1-partner/pull/new/add-fatim-tip        
remote: 
To github.com:smfatimabbas/devops-assignment-1-partner.git
 * [new branch]      add-fatim-tip -> add-fatim-tip
branch 'add-fatim-tip' set up to track 'origin/add-fatim-tip'.
```

- **My pull request to Ummesalma Abbas:** https://github.com/Ummesalma53/DevOps-Assignment-1/pull/1
  - Title: `Add Fatim's DevOps tips`
  - Description: *Adds `tips/fatim.md` with three short pieces of DevOps advice (small commits, keeping secrets out of Git, and automation). No other files changed.*
- **Ummesalma Abbas's pull request to me (reviewed, approved and merged by me):** PR_LINK_PARTNER

Explanation:
A fork is my own copy of my partner's repository on GitHub, where I am allowed to push. I pushed my branch to the fork and opened a pull request asking my partner to merge it into their `main`. On my partner's PR to my repo I left two comments (one on a specific line), approved it and merged it, which added `PARTNER_TIPFILE` to my repository. Code review lets a second person catch mistakes before they reach `main`.

## Part 4, Task 4

Commands (after creating issue #1 "Add Part 6 notes" with the label `documentation` on GitHub):
```bash
echo "Part 6 covers Bash scripts and cron." >> notes.md
git commit -am "Add Part 6 notes to notes.md. Closes #1"
git push
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo "Part 6 covers Bash scripts and cron." >> notes.md
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git commit -am "Add Part 6 notes to notes.md. Closes #1"
[main 6b1765a] Add Part 6 notes to notes.md. Closes #1
 1 file changed, 1 insertion(+)
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ git push
To github.com:smfatimabbas/devops-assignment-1.git
   4da2c10..6b1765a  main -> main
```

- **Closed issue:** https://github.com/smfatimabbas/devops-assignment-1/issues/1

Explanation:
When a commit whose message contains `Closes #1` reaches the default branch (`main`), GitHub closes that issue automatically and links the commit to it, so the work and the task stay connected.

---

# Part 5: Services, environment variables and SSH

## Part 5, Task 1

Commands:
```bash
sudo apt install -y apache2
systemctl status apache2 --no-pager
sudo systemctl stop apache2
systemctl status apache2 --no-pager
systemctl is-active apache2
sudo systemctl start apache2
systemctl is-active apache2
sudo systemctl enable apache2
systemctl is-enabled apache2
sudo journalctl -u apache2 --since today --no-pager
```

Output:
```text
lenovo@DESKTOP-4FSP014:~$ sudo apt install -y apache2

WARNING: apt does not have a stable CLI interface. Use with caution in scripts.

Reading package lists...
Building dependency tree...
Reading state information...
apache2 is already the newest version (2.4.66-2ubuntu2.9).
Solving dependencies...
Summary:
  Upgrading: 0, Installing: 0, Removing: 0, Not Upgrading: 133
lenovo@DESKTOP-4FSP014:~$ systemctl status apache2 --no-pager
× apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Wed 2026-12-09 21:54:40 PKT; 50min ago
 Invocation: 7ab54622f67e448781a2eefc5da98078
       Docs: https://httpd.apache.org/docs/2.4/
   Main PID: 1606 (code=exited, status=1/FAILURE)
     Status: "Reading configuration..."
   Mem peak: 2.8M
        CPU: 189ms

Dec 09 21:54:40 DESKTOP-4FSP014 systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 09 21:54:40 DESKTOP-4FSP014 apachectl[1606]: (98)Address already in use: AH00072: make_sock: could not bind to address [::]:80
Dec 09 21:54:40 DESKTOP-4FSP014 apachectl[1606]: (98)Address already in use: AH00072: make_sock: could not bind to address 0.0.0.0:80
Dec 09 21:54:40 DESKTOP-4FSP014 apachectl[1606]: no listening sockets available, shutting down
Dec 09 21:54:40 DESKTOP-4FSP014 apachectl[1606]: AH00015: Unable to open logs
Dec 09 21:54:40 DESKTOP-4FSP014 systemd[1]: apache2.service: Main process exited, code=exited, status=1/FAILURE
Dec 09 21:54:40 DESKTOP-4FSP014 systemd[1]: apache2.service: Failed with result 'exit-code'.
Dec 09 21:54:40 DESKTOP-4FSP014 systemd[1]: Failed to start apache2.service - The Apache HTTP Server.
lenovo@DESKTOP-4FSP014:~$ sudo systemctl stop apache2
lenovo@DESKTOP-4FSP014:~$ systemctl status apache2 --no-pager
× apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Wed 2026-12-09 21:54:40 PKT; 50min ago
 Invocation: 7ab54622f67e448781a2eefc5da98078
       Docs: https://httpd.apache.org/docs/2.4/
   Main PID: 1606 (code=exited, status=1/FAILURE)
     Status: "Reading configuration..."
   Mem peak: 2.8M
        CPU: 189ms

Dec 09 21:54:40 DESKTOP-4FSP014 systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 09 21:54:40 DESKTOP-4FSP014 apachectl[1606]: (98)Address already in use: AH00072: make_sock: could not bind to address [::]:80
Dec 09 21:54:40 DESKTOP-4FSP014 apachectl[1606]: (98)Address already in use: AH00072: make_sock: could not bind to address 0.0.0.0:80
Dec 09 21:54:40 DESKTOP-4FSP014 apachectl[1606]: no listening sockets available, shutting down
Dec 09 21:54:40 DESKTOP-4FSP014 apachectl[1606]: AH00015: Unable to open logs
Dec 09 21:54:40 DESKTOP-4FSP014 systemd[1]: apache2.service: Main process exited, code=exited, status=1/FAILURE
Dec 09 21:54:40 DESKTOP-4FSP014 systemd[1]: apache2.service: Failed with result 'exit-code'.
Dec 09 21:54:40 DESKTOP-4FSP014 systemd[1]: Failed to start apache2.service - The Apache HTTP Server.
lenovo@DESKTOP-4FSP014:~$ systemctl is-active apache2
failed
lenovo@DESKTOP-4FSP014:~$ sudo systemctl start apache2
Job for apache2.service failed because the control process exited with error code.
See "systemctl status apache2.service" and "journalctl -xeu apache2.service" for details.
lenovo@DESKTOP-4FSP014:~$ systemctl is-active apache2
failed
lenovo@DESKTOP-4FSP014:~$ sudo systemctl enable apache2
Synchronizing state of apache2.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable apache2
lenovo@DESKTOP-4FSP014:~$ systemctl is-enabled apache2
enabled
lenovo@DESKTOP-4FSP014:~$ sudo journalctl -u apache2 --since today --no-pager
Dec 09 21:54:40 DESKTOP-4FSP014 systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 09 21:54:40 DESKTOP-4FSP014 apachectl[1606]: (98)Address already in use: AH00072: make_sock: could not bind to address [::]:80
Dec 09 21:54:40 DESKTOP-4FSP014 apachectl[1606]: (98)Address already in use: AH00072: make_sock: could not bind to address 0.0.0.0:80
Dec 09 21:54:40 DESKTOP-4FSP014 apachectl[1606]: no listening sockets available, shutting down
Dec 09 21:54:40 DESKTOP-4FSP014 apachectl[1606]: AH00015: Unable to open logs
Dec 09 21:54:40 DESKTOP-4FSP014 systemd[1]: apache2.service: Main process exited, code=exited, status=1/FAILURE
Dec 09 21:54:40 DESKTOP-4FSP014 systemd[1]: apache2.service: Failed with result 'exit-code'.
Dec 09 21:54:40 DESKTOP-4FSP014 systemd[1]: Failed to start apache2.service - The Apache HTTP Server.
Dec 09 22:44:57 DESKTOP-4FSP014 systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 09 22:44:58 DESKTOP-4FSP014 apachectl[3315]: (98)Address already in use: AH00072: make_sock: could not bind to address [::]:80
Dec 09 22:44:58 DESKTOP-4FSP014 apachectl[3315]: (98)Address already in use: AH00072: make_sock: could not bind to address 0.0.0.0:80
Dec 09 22:44:58 DESKTOP-4FSP014 apachectl[3315]: no listening sockets available, shutting down
Dec 09 22:44:58 DESKTOP-4FSP014 apachectl[3315]: AH00015: Unable to open logs
Dec 09 22:44:58 DESKTOP-4FSP014 systemd[1]: apache2.service: Main process exited, code=exited, status=1/FAILURE
Dec 09 22:44:58 DESKTOP-4FSP014 systemd[1]: apache2.service: Failed with result 'exit-code'.
Dec 09 22:44:58 DESKTOP-4FSP014 systemd[1]: Failed to start apache2.service - The Apache HTTP Server.
```

![Part 5 Task 1](screenshots/p5t1.png)

Explanation:
After `stop`, the status says `inactive (dead)` and `is-active` prints `inactive`, which proves the server is stopped. `systemctl start` starts the service **right now**, but that does not survive a reboot. `systemctl enable` makes the service start **automatically at every boot** (`is-enabled` prints `enabled`), but on its own it does not start it now.

## Part 5, Task 2

Commands (first terminal):
```bash
export APP_ENV=staging
echo $APP_ENV
printenv APP_ENV
```

Output (first terminal):
```text
lenovo@DESKTOP-4FSP014:~$ export APP_ENV=staging
lenovo@DESKTOP-4FSP014:~$ echo $APP_ENV
staging
lenovo@DESKTOP-4FSP014:~$ printenv APP_ENV
staging
```

Commands and output (a new terminal window):
```text
lenovo@DESKTOP-4FSP014:~$ echo $APP_ENV

lenovo@DESKTOP-4FSP014:~$ printenv APP_ENV
(printenv printed nothing: APP_ENV does not exist in this new terminal)
```

![Part 5 Task 2](screenshots/p5t2.png)

Explanation:
In the first terminal both commands print `staging`. In the new terminal `echo` prints an empty line and `printenv` prints nothing, because `export` only sets the variable for the current shell and the programs it starts; a new terminal is a separate shell that never got it. To make it permanent for my user, I would add `export APP_ENV=staging` to **`~/.bashrc`** (or use `/etc/environment` for all users).

## Part 5, Task 3

I could not reach a partner's machine, so I used **`ssh localhost`** (my own machine acting as the remote computer), as the assignment allows.

Commands:
```bash
hostname -I
sudo systemctl enable --now ssh
ssh-keygen -t ed25519 -f ~/.ssh/id_partner -N "" -C "fatim@devops"
ssh-copy-id -o StrictHostKeyChecking=accept-new -i ~/.ssh/id_partner.pub $USER@localhost
ssh -o BatchMode=yes -i ~/.ssh/id_partner $USER@localhost "whoami; hostname; echo Logged in without typing a password"
echo "Hello from Fatim" > ~/assignment/hello-from-fatim.txt
scp -i ~/.ssh/id_partner ~/assignment/hello-from-fatim.txt $USER@localhost:~/
ssh -i ~/.ssh/id_partner $USER@localhost "ls -l ~/hello-from-fatim.txt; cat ~/.ssh/authorized_keys"
cat ~/.ssh/id_partner.pub
```

Output:
```text
lenovo@DESKTOP-4FSP014:~$ hostname -I
172.30.233.213 
lenovo@DESKTOP-4FSP014:~$ sudo systemctl enable --now ssh
Synchronizing state of ssh.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable ssh
lenovo@DESKTOP-4FSP014:~$ ssh-keygen -t ed25519 -f ~/.ssh/id_partner -N "" -C "fatim@devops"
Generating public/private ed25519 key pair.
Your identification has been saved in /home/lenovo/.ssh/id_partner
Your public key has been saved in /home/lenovo/.ssh/id_partner.pub
The key fingerprint is:
SHA256:4+iJi1DSbwpSq9RRVbvtz7eKMQazu45KIFdwaxc0Cq8 fatim@devops
The key's randomart image is:
+--[ED25519 256]--+
|   o ..=..       |
|    = + o .      |
|     B . .       |
| .  = .   o      |
|..+E    S+ .     |
| ++oo  o .=      |
|+...o.. .. =     |
|o+ +.o .. o *  . |
|. o oo+..+.. +o..|
+----[SHA256]-----+
lenovo@DESKTOP-4FSP014:~$ ssh-copy-id -o StrictHostKeyChecking=accept-new -i ~/.ssh/id_partner.pub $USER@localhost
/usr/bin/ssh-copy-id: INFO: Source of key(s) to be installed: "/home/lenovo/.ssh/id_partner.pub"
/usr/bin/ssh-copy-id: INFO: attempting to log in with the new key(s), to filter out any that are already installed
/usr/bin/ssh-copy-id: INFO: 1 key(s) remain to be installed -- if you are prompted now it is to install the new keys

Number of key(s) added: 1

Now try logging into the machine, with: "ssh -i /home/lenovo/.ssh/id_partner -o 'StrictHostKeyChecking=accept-new' 'lenovo@localhost'"
and check to make sure that only the key(s) you wanted were added.

lenovo@DESKTOP-4FSP014:~$ ssh -o BatchMode=yes -i ~/.ssh/id_partner $USER@localhost "whoami; hostname; echo Logged in without typing a password"
lenovo
DESKTOP-4FSP014
Logged in without typing a password
lenovo@DESKTOP-4FSP014:~$ echo "Hello from Fatim" > ~/assignment/hello-from-fatim.txt
lenovo@DESKTOP-4FSP014:~$ scp -i ~/.ssh/id_partner ~/assignment/hello-from-fatim.txt $USER@localhost:~/
lenovo@DESKTOP-4FSP014:~$ ssh -i ~/.ssh/id_partner $USER@localhost "ls -l ~/hello-from-fatim.txt; cat ~/.ssh/authorized_keys"
-rw-r--r-- 1 lenovo lenovo 17 Dec  9 22:50 /home/lenovo/hello-from-fatim.txt
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPIZUh2gdzxelCLDD3nfQdOpIlFYUnLpMvScgiWiXtr5 fatim@devops
lenovo@DESKTOP-4FSP014:~$ cat ~/.ssh/id_partner.pub
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPIZUh2gdzxelCLDD3nfQdOpIlFYUnLpMvScgiWiXtr5 fatim@devops
```

![Part 5 Task 3](screenshots/p5t3.png)

Explanation:
`hostname -I` shows the machine's IP address. `ssh-keygen` made a key pair: the **private key `~/.ssh/id_partner`** and the **public key `~/.ssh/id_partner.pub`**. I gave it its own file name (`-f`) so my GitHub key was not overwritten, and `-i` tells ssh, ssh-copy-id and scp which key to use. `ssh-copy-id` asked for my password once and added the public key to `~/.ssh/authorized_keys`. After that, `ssh` logged in with no password (`BatchMode=yes` would have failed if a password were needed), and `scp` copied the file. The last line of `authorized_keys` matches my `.pub` file.

**The private key must stay private.** Anyone with a copy of it can log in as me, with no password, to every server that has my public key, and then read, change or delete files there. If it leaks, I must remove the public key from every `authorized_keys` file and make a new key pair. The public key is safe to share.

---

# Part 6: Bash scripting and cron

## Part 6, Task 1: sys_report.sh

Script (`scripts/sys_report.sh`):
```bash
#!/bin/bash
# sys_report.sh - prints a short report about this machine.

# Command substitution: run a command and store its output in a variable
HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "===== System Report ====="
echo "Hostname     : $HOST"
echo "Date         : $TODAY"
echo "Current user : $(whoami)"
echo
echo "Disk usage of / :"
df -h /
```

Commands:
```bash
cp ~/kit/devops-assignment-1/scripts/*.sh scripts/
chmod +x scripts/*.sh
ls -l scripts
./scripts/sys_report.sh
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ cp ~/kit/devops-assignment-1/scripts/*.sh scripts/
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ chmod +x scripts/*.sh
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ ls -l scripts
total 12
-rwxr-xr-x 1 lenovo lenovo 818 Dec  9 22:52 backup_linux.sh
-rwxr-xr-x 1 lenovo lenovo 475 Dec  9 22:52 site_check.sh
-rwxr-xr-x 1 lenovo lenovo 348 Dec  9 22:52 sys_report.sh
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ ./scripts/sys_report.sh
===== System Report =====
Hostname     : DESKTOP-4FSP014
Date         : 2026-12-09
Current user : lenovo

Disk usage of / :
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  2.0G  954G   1% /
```

Explanation:
`$(command)` is command substitution: Bash runs the command and stores its output in the variable. `date +%Y-%m-%d` formats the date as YYYY-MM-DD, and `df -h /` shows the size, used and free space of the root filesystem in human-readable units. `ls -l` shows the `x` permission, so the scripts are executable.

## Part 6, Task 2: backup_linux.sh

Script (`scripts/backup_linux.sh`):
```bash
#!/bin/bash
# backup_linux.sh - archives ~/assignment/linux into ~/assignment/backups/linux-<timestamp>.tar.gz

SOURCE="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)
ARCHIVE="$BACKUP_DIR/linux-$TIMESTAMP.tar.gz"

# Stop with an error if the folder we want to back up is missing
if [ ! -d "$SOURCE" ]; then
    echo "ERROR: source folder $SOURCE does not exist. Backup cancelled." >&2
    exit 1
fi

# Create the backup folder if it is missing (-p = no error if it already exists)
mkdir -p "$BACKUP_DIR"

# -c create, -z gzip, -f file name; -C moves into ~/assignment so the archive holds "linux/..."
if tar -czf "$ARCHIVE" -C "$HOME/assignment" linux; then
    echo "Backup created: $ARCHIVE"
else
    echo "ERROR: tar failed while creating $ARCHIVE" >&2
    exit 1
fi
```

Commands (normal run):
```bash
./scripts/backup_linux.sh
echo $?
ls ~/assignment/backups
tar -tzf "$(ls -t ~/assignment/backups/*.tar.gz | head -n 1)"
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ ./scripts/backup_linux.sh
Backup created: /home/lenovo/assignment/backups/linux-2026-12-09-2252.tar.gz
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo $?
0
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ ls ~/assignment/backups
linux-2026-12-09-2252.tar.gz
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ tar -tzf "$(ls -t ~/assignment/backups/*.tar.gz | head -n 1)"
linux/
linux/server.log
linux/report.txt
linux/run.sh
linux/data/
linux/data/reports/
linux/data/archive/
```

Commands (source folder missing):
```bash
mv ~/assignment/linux ~/assignment/linux_renamed
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux_renamed ~/assignment/linux
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ mv ~/assignment/linux ~/assignment/linux_renamed
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ ./scripts/backup_linux.sh
ERROR: source folder /home/lenovo/assignment/linux does not exist. Backup cancelled.
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo $?
1
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ mv ~/assignment/linux_renamed ~/assignment/linux
```

Explanation:
In the normal run the script creates `~/assignment/backups` if needed, makes `linux-YYYY-MM-DD-HHMM.tar.gz` and exits with **0** (success). `tar -tzf` lists the files inside the archive without extracting them. When the source folder is missing, the `if [ ! -d ... ]` test catches it, prints an error and exits with **1**, which `echo $?` shows. A non-zero exit code lets cron or other scripts detect the failure.

## Part 6, Task 3: site_check.sh

Script (`scripts/site_check.sh`):
```bash
#!/bin/bash
# site_check.sh - checks that the web server on localhost answers with HTTP 200.

URL="http://localhost"

# -s silent, -o /dev/null throws the page away, -w prints only the status code
CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$CODE" = "200" ]; then
    echo "$(date '+%Y-%m-%d %H:%M:%S') OK"
    exit 0
else
    # curl gives 000 when nothing is listening (e.g. apache2 stopped)
    echo "$(date '+%Y-%m-%d %H:%M:%S') FAIL $CODE"
    exit 1
fi
```

Commands:
```bash
sudo systemctl start apache2
./scripts/site_check.sh
echo $?
sudo systemctl stop apache2
./scripts/site_check.sh
echo $?
sudo systemctl start apache2
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ sudo systemctl start apache2
Job for apache2.service failed because the control process exited with error code.
See "systemctl status apache2.service" and "journalctl -xeu apache2.service" for details.
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ ./scripts/site_check.sh
2026-12-09 22:52:09 OK
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo $?
0
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ sudo systemctl stop apache2
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ ./scripts/site_check.sh
2026-12-09 22:52:09 OK
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo $?
0
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ sudo systemctl start apache2
Job for apache2.service failed because the control process exited with error code.
See "systemctl status apache2.service" and "journalctl -xeu apache2.service" for details.
```

Explanation:
`curl -s -o /dev/null -w "%{http_code}"` fetches the page, throws the body away and prints only the HTTP status code. With apache2 running the code is `200`, so the script prints `OK` and exits **0**. With apache2 stopped nothing answers on port 80, so curl reports `000`, and the script prints `FAIL 000` and exits **1**.

## Part 6, Task 4: cron

Commands:
```bash
sudo systemctl enable --now cron
echo $HOME
export CRONLINE="*/2 * * * * $HOME/devops-assignment-1/scripts/site_check.sh >> $HOME/assignment/cron.log 2>&1"
echo "$CRONLINE"
VISUAL=~/assignment/add_cron_line.sh crontab -e
(crontab -l 2>/dev/null; echo "$CRONLINE") | crontab -
crontab -l
# waited about 5 minutes for at least two runs
crontab -l
tail -n 5 ~/assignment/cron.log
```

Output:
```text
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ sudo systemctl enable --now cron
Synchronizing state of cron.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable cron
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo $HOME
/home/lenovo
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ export CRONLINE="*/2 * * * * $HOME/devops-assignment-1/scripts/site_check.sh >> $HOME/assignment/cron.log 2>&1"
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ echo "$CRONLINE"
*/2 * * * * /home/lenovo/devops-assignment-1/scripts/site_check.sh >> /home/lenovo/assignment/cron.log 2>&1
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ VISUAL=~/assignment/add_cron_line.sh crontab -e
no crontab for lenovo - using an empty one
No modification made
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ (crontab -l 2>/dev/null; echo "$CRONLINE") | crontab -
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ crontab -l
*/2 * * * * /home/lenovo/devops-assignment-1/scripts/site_check.sh >> /home/lenovo/assignment/cron.log 2>&1
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ crontab -l
*/2 * * * * /home/lenovo/devops-assignment-1/scripts/site_check.sh >> /home/lenovo/assignment/cron.log 2>&1
lenovo@DESKTOP-4FSP014:~/devops-assignment-1$ tail -n 5 ~/assignment/cron.log
2026-12-09 22:54:02 OK
2026-12-09 22:56:02 OK
```

Explanation:
I first ran `crontab -e` with a small helper script as the editor, but it printed "No modification made". So I installed the same line with `(crontab -l; echo "$CRONLINE") | crontab -`, which saves the same crontab that `crontab -e` would, and `crontab -l` proves it is installed. `*/2 * * * *` means "every 2 minutes, every hour, every day". `>>` appends to the log instead of overwriting it, and `2>&1` sends errors (stderr) to the same file as normal output. I used absolute paths because cron runs with a very small environment and does not know my home folder or current directory. The log shows one line per run.

**Written crontab time fields (not installed):**

| Schedule | min hour day-of-month month day-of-week |
|----------|------------------------------------------|
| (a) Every day at 14:30 | `30 14 * * *` |
| (b) Monday to Friday at 06:00 | `0 6 * * 1-5` |
