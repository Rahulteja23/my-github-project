# Task 7 · To-do list

Run these commands from the repository root with Python 3.8 or newer.

```bash
python todo/cli.py "Learn Git"
python todo/cli.py
python -m unittest discover -s todo -v
```

The first command prints a numbered task and a count of 1. The second reports 0 tasks. Each invocation starts with an empty list. The tests cover empty, single and multiple tasks, plus the independence of the list returned by view_tasks.

## Reproduce the Git exercise

```bash
bash todo/run.sh
```

The script initializes todo.py with an empty list in a temporary Git repository and creates two clones. One clone develops feature-add while the other develops feature-view. After the first merge, the second clone integrates the latest main before merging its own feature.

The temporary main branch then introduces an off-by-one error. The empty list initially counts as 1. The bugfix-count branch changes `len(tasks) + 1` to `len(tasks)`. The assertion runs on the branch and again on main. The final example adds and displays “Learn Git” and verifies the count is 1.

The script prints its temporary directory and only pushes to a local bare repository. No GitHub account is required to repeat the exercise.
