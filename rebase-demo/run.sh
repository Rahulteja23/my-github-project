#!/bin/sh
# This exercise writes only inside a new, isolated repository.
set -eu
demo=$(mktemp -d)
printf 'Practice repository: %s\n' "$demo"
cd "$demo"
git init -qb main
git config user.name "Git Lab"
git config user.email "lab@example.invalid"
git config core.hooksPath .git/hooks
save_change() {
    printf '%s\n' "$1" >> "$2"
    git add "$2"
    git commit -qm "$1"
}
save_change "Initial project setup" README.txt
git switch -qc feature-branch
save_change "Implement first feature" feature1.txt
save_change "Implement second feature" feature2.txt
git switch -q main
save_change "Update main branch" README.txt
git switch -q feature-branch
echo "Before simple rebase"
git log --oneline --graph --all
git rebase main
git merge-base --is-ancestor main HEAD
echo "After simple rebase"
git log --oneline --graph --all
git switch -qc interactive-demo
save_change "Change A" a.txt
save_change "Change B" a.txt
save_change "Change C" c.txt
save_change "Change D" d.txt
save_change "Change E" unwanted.txt
git branch before-cleanup
echo "Before interactive rebase"
git log --oneline --reverse feature-branch..HEAD
cat > .git/sequence <<'EDITOR'
#!/bin/sh
set -eu
awk '
$1 == "pick" { id[$NF]=$2 }
END {
    if (!id["A"] || !id["B"] || !id["C"] || !id["D"] || !id["E"]) exit 1
    print "pick", id["A"], "Change A"
    print "squash", id["B"], "Change B"
    print "reword", id["D"], "Change D"
    print "pick", id["C"], "Change C"
    print "drop", id["E"], "Change E"
}' "$1" > "$1.new"
mv "$1.new" "$1"
cat "$1"
EDITOR
cat > .git/message <<'EDITOR'
#!/bin/sh
set -eu
if grep -qx 'Change D' "$1"; then
    echo "Implement fourth change" > "$1"
else
    echo "Combine changes A and B" > "$1"
fi
EDITOR
chmod +x .git/sequence .git/message
GIT_SEQUENCE_EDITOR=.git/sequence GIT_EDITOR=.git/message git rebase -i HEAD~5
echo "After interactive rebase"
git log --reverse --oneline feature-branch..HEAD
test "$(git rev-list --count feature-branch..HEAD)" = 3
test "$(git log --reverse --format=%s feature-branch..HEAD)" = "$(printf 'Combine changes A and B\nImplement fourth change\nChange C')"
test "$(git diff --name-status before-cleanup HEAD)" = "$(printf 'D\tunwanted.txt')"
test -z "$(git status --porcelain)"
git status
