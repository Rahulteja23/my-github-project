# Local commit checks

These hooks are opt-in. Run the following in Git Bash from the root of a fresh lab clone. The setting applies to this clone only. Keep existing hooks if you already use a custom hooks path.

```sh
chmod +x hooks-demo/hooks/pre-commit hooks-demo/hooks/commit-msg
git config --local core.hooksPath hooks-demo/hooks
```

The pre-commit script scans added lines in staged Python files for the marker DEBUG or a breakpoint() call. This simple text check can also match comments or strings. The commit-msg script requires a trimmed first line of at least 10 characters.

Try the following in a disposable branch. The first two commits should be blocked. The third should succeed.

```sh
git switch -c try-hooks
echo 'print("DEBUG: trace")' > hook-example.py
git add hook-example.py
git commit -m "Test debug marker"
echo 'print("Ready")' > hook-example.py
git add hook-example.py
git commit -m "Fix"
git commit -m "Add clean example"
```

To remove the local override, run `git config --local --unset core.hooksPath`.
