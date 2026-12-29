#!/usr/bin/env bash
# Run with Git Bash. All commits and pushes stay in a new temporary directory.
set -euo pipefail
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
export GIT_AUTHOR_NAME="Git Lab" GIT_AUTHOR_EMAIL="lab@example.invalid"
export GIT_COMMITTER_NAME="$GIT_AUTHOR_NAME" GIT_COMMITTER_EMAIL="$GIT_AUTHOR_EMAIL"
export GIT_MERGE_AUTOEDIT=no PYTHONDONTWRITEBYTECODE=1
demo="$(mktemp -d)"
echo "Demo directory: $demo"

cd "$demo"
set -x
git init -q --bare -b main FULL-STACK-remote.git
git init -qb main seed
cd seed
printf "Git lab\n" > README.txt
printf "Initial version\n" > file.txt
git add .
git commit -m "Initial project"
git push ../FULL-STACK-remote.git main
cd ..
git clone FULL-STACK-remote.git FULL-STACK
git clone FULL-STACK-remote.git FULL-STACK-2

## Clone 1 updates the README
cd "$demo/FULL-STACK"
git status -sb
printf "User 1 contribution\n" >> README.txt
git add README.txt
git commit -m "Update project README"
git push origin main

## Clone 2 pulls the update and adds contributor.txt
cd "$demo/FULL-STACK-2"
git pull --ff-only origin main
printf "User 2 contribution\n" > contributor.txt
git add contributor.txt
git commit -m "Add contributor notes"
git push origin main

## Clone 1 verifies the shared files
cd "$demo/FULL-STACK"
git pull --ff-only origin main
git log --oneline -3
ls

## Start the login page
cd "$demo/FULL-STACK"
git switch -c feature-login-page
printf "<h1>Login</h1>\n" > login.html
git add login.html
git commit -m "Add login page"
git push -u origin feature-login-page

## Add a visible label and an email field after review
cd "$demo/FULL-STACK"
printf "<h1>Login</h1>\n<label for=\"email\">Email</label>\n<input id=\"email\" type=\"email\">\n" > login.html
git add login.html
git commit -m "Add accessible email input"
git push

## Clone 2 merges the updated login page
cd "$demo/FULL-STACK-2"
git switch main
git fetch origin
git merge --no-ff origin/feature-login-page -m "Merge login feature"
git push origin main

## Clone 1 synchronizes main and checks the log
cd "$demo/FULL-STACK"
git switch main
git pull --ff-only origin main
git log --oneline -4

## Clone 1 edits the shared line on branch-X
cd "$demo/FULL-STACK"
git switch -c branch-X
printf "Version from user 1\n" > file.txt
git add file.txt
git commit -m "Update file from user 1"
git push -u origin branch-X

## Clone 2 edits the same line on branch-Y
cd "$demo/FULL-STACK-2"
git switch main
git pull --ff-only origin main
git switch -c branch-Y
printf "Version from user 2\n" > file.txt
git add file.txt
git commit -m "Update file from user 2"
git push -u origin branch-Y

## Merge branch-Y first
cd "$demo/FULL-STACK-2"
git switch main
git merge --no-ff branch-Y -m "Merge branch Y"
git push origin main

## Reproduce the conflict on branch-X
cd "$demo/FULL-STACK"
git fetch origin
if git merge origin/main; then
  echo "Expected this operation to be blocked." >&2
  exit 1
fi
cat file.txt

## Replace the conflict markers with one combined line
cd "$demo/FULL-STACK"
printf "Combined update from users 1 and 2\n" > file.txt
git add file.txt
git commit -m "Resolve merge conflict"
git push origin branch-X

## Merge the resolved branch into main
cd "$demo/FULL-STACK-2"
git fetch origin
git merge --no-ff origin/branch-X -m "Merge resolved branch X"
git push origin main

## Verify the final file and branch
cd "$demo/FULL-STACK-2"
cat file.txt
git status -sb
