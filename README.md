# Git and GitHub lab

This individual lab uses two working copies to practise collaboration. The original Git fundamentals notes are in [README.txt](README.txt).

## Task 5 — Pull requests and conflicts

Open [login.html](login.html) locally with sample inputs. This is a form demonstration with no authentication service. The shared [file.txt](file.txt) captures the resolution of two edits to one line.

Run [the two-clone exercise](workflow-demo/README.md) with `bash workflow-demo/run.sh` to reproduce the login branch, the conflict and its resolution.

## Task 7 — To-do list

[Add, view and count tasks](todo/README.md) with `python todo/cli.py "Learn Git"`. Run `bash todo/run.sh` to repeat the two feature merges and the count fix.

### Additional calculator exercise

Follow the [calculator instructions](calculator/README.md) to add, subtract and run the tests.

## Task 8 — Git hooks

Run `bash hooks-demo/reference/run.sh` to [test the three hooks](hooks-demo/reference/README.md) in a fresh local repository. The script demonstrates two rejected commits and one accepted commit.

The [two local checks](hooks-demo/README.md) reject debug markers in staged Python changes and short commit subjects. They are opt-in.

## Task 9 — Rebase

Run [the isolated history exercise](rebase-demo/README.md) to see the before and after commits. The script creates its own temporary repository.
