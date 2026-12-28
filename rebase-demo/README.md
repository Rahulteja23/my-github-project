# Rebase exercise

From the lab repository root, run `sh rebase-demo/run.sh` in Git Bash. It creates an isolated temporary repository and prints its location. The exercise leaves the caller’s branch and files alone.

The first rebase moves two feature commits onto the updated main branch. The interactive replay uses scripted editors to combine A and B, move D before C, rename D and drop E. The original five commits remain available on the local branch `before-cleanup`.

Inside the temporary directory, compare the histories and inspect what changed.

```sh
git log --reverse --oneline feature-branch..before-cleanup
git log --reverse --oneline feature-branch..interactive-demo
git diff --name-status before-cleanup interactive-demo
```

Only unwanted.txt should disappear. Prefer merging on shared branches when others may already depend on those commits.
