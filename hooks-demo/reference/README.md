# Task 8 · Commit and receive hooks

From the repository root, run the following in Git Bash.

```bash
bash hooks-demo/reference/run.sh
```

The script creates a new temporary repository, copies the first two scripts to its .git/hooks directory and makes them executable. It leaves the hooks in your existing clone unchanged.

| Staged change | Commit subject | Expected result |
| --- | --- | --- |
| `print(123)` | Add debug statement | The pre-commit hook blocks the debug statement. |
| `value = 123` | fix | The commit-msg hook rejects a first line shorter than 10 characters. |
| `value = 123` | Add application value | Git creates the only commit on main. |

The pre-commit check reads added lines in staged Python files and looks for `print(`, `breakpoint(` or `DEBUG`. It can also match comments and legitimate output, so use it for this exercise.

The post-receive example runs on a temporary bare remote. After the push it prints the new main commit ID. A self-hosted server can use that event to run tests. On GitHub, a push can start a GitHub Actions workflow or notify a webhook.
