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

here="$(cd -- "$(dirname -- "$0")" && pwd)"
cd "$demo"
git init -qb main FULL-STACK
cd FULL-STACK
cp "$here/pre-commit" "$here/commit-msg" .git/hooks/
set -x

## Enable and inspect both local hooks
cd "$demo/FULL-STACK"
chmod +x .git/hooks/pre-commit .git/hooks/commit-msg
cat .git/hooks/pre-commit
cat .git/hooks/commit-msg

## Block a debug statement, reject a short subject and accept a clean commit
cd "$demo/FULL-STACK"
printf 'print(123)\n' > app.py
git add app.py
if git commit -m "Add debug statement"; then
  echo "Expected this operation to be blocked." >&2
  exit 1
fi
printf 'value = 123\n' > app.py
git add app.py
if git commit -m "fix"; then
  echo "Expected this operation to be blocked." >&2
  exit 1
fi
git commit -m "Add application value"
git status -sb

## Install the post-receive example in a local bare repository
git init -q --bare -b main ../hooks-remote.git
cp "$here/post-receive" ../hooks-remote.git/hooks/post-receive

## Inspect the receiver and push the accepted commit
cd "$demo/FULL-STACK"
chmod +x ../hooks-remote.git/hooks/post-receive
cat ../hooks-remote.git/hooks/post-receive
git remote add origin ../hooks-remote.git
git push -u origin main
