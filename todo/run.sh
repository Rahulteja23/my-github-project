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
git init -q --bare -b main todo-remote.git
git init -qb main seed
cd seed
printf 'tasks = []\n' > todo.py
git add .
git commit -m "Initial project"
git push ../todo-remote.git main
cd ..
git clone todo-remote.git FULL-STACK
git clone todo-remote.git FULL-STACK-2

## Check the shared to-do project
cd "$demo/FULL-STACK"
git remote -v
git status -sb
cat todo.py

## Implement the add operation
cd "$demo/FULL-STACK"
git switch -c feature-add
printf 'def add_task(tasks, title):\n    tasks.append(title)\n' > add.py
git add add.py
git commit -m "Implement add task"
git push -u origin feature-add

## Implement the view operation
cd "$demo/FULL-STACK-2"
git switch -c feature-view
printf 'def view_tasks(tasks):\n    return list(tasks)\n' > view.py
git add view.py
git commit -m "Implement view tasks"
git push -u origin feature-view

## Merge feature-add into main
cd "$demo/FULL-STACK"
git switch main
git merge --no-ff feature-add -m "Merge add feature"
git push origin main

## Bring the updated main into feature-view
cd "$demo/FULL-STACK-2"
git fetch origin
git merge origin/main --no-edit
git push
git switch main
git pull --ff-only origin main

## Merge feature-view into main
cd "$demo/FULL-STACK-2"
git merge --no-ff feature-view -m "Merge view feature"
git push origin main

## Reproduce the count error in the isolated repository
cd "$demo/FULL-STACK"
git pull --ff-only origin main
printf 'def count_tasks(tasks):\n    return len(tasks) + 1\n' > count.py
git add count.py
git commit -m "Introduce count bug"
git push origin main
python -c 'from count import count_tasks; print(count_tasks([]))'

## Fix the count on a new branch and test the empty list
cd "$demo/FULL-STACK-2"
git pull --ff-only origin main
git switch -c bugfix-count
printf 'def count_tasks(tasks):\n    return len(tasks)\n' > count.py
python -c 'from count import count_tasks; assert count_tasks([]) == 0; print("Test passed")'
git add count.py

## Commit and push the correction
cd "$demo/FULL-STACK-2"
git commit -m "Fix task count"
git push -u origin bugfix-count

## Merge the correction and repeat the test on main
cd "$demo/FULL-STACK"
git fetch origin
git merge --no-ff origin/bugfix-count -m "Merge count bug fix"
git push origin main
python -c 'from count import count_tasks; assert count_tasks([]) == 0; print("Test passed")'

## Check the full add, view and count sequence
cd "$demo/FULL-STACK"
python -c 'from todo import tasks; from add import add_task; from view import view_tasks; from count import count_tasks; add_task(tasks, "Learn Git"); print("1.", view_tasks(tasks)[0]); assert count_tasks(tasks) == 1; print("Correct count:", count_tasks(tasks))'
git status -sb
