# Task 5 · Two working copies

Run this from the repository root in Git Bash with Git 2.28 or newer.

```bash
bash workflow-demo/run.sh
```

The script creates a temporary bare remote and two clones. Its printed directory stays available for inspection. No GitHub credentials or second account are needed.

1. The first clone updates README.txt. The second pulls with `--ff-only`, adds contributor.txt and pushes. The first pulls and checks the three most recent commits.
2. The login branch gains a visible email label. The second clone fetches the updated branch and merges it with `--no-ff`.
3. Both clones change the first line of file.txt. Merging branch-Y first produces an intentional conflict when branch-X merges the latest main. The script displays the conflict markers and commits the combined line.

Expect `Combined update from users 1 and 2` and `## main...origin/main` at the end. Commit IDs vary by run.

The original solo pull requests cover the [login page](https://github.com/Rahulteja23/my-github-project/pull/4), [branch-Y](https://github.com/Rahulteja23/my-github-project/pull/6) and [branch-X](https://github.com/Rahulteja23/my-github-project/pull/5). The local replay uses smaller example files.
