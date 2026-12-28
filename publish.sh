#!/usr/bin/env bash
# Run manually from Git Bash after creating your own empty GitHub repository.
set -eu
cd -- "$(dirname -- "$0")"
fail() { echo "$*" >&2; exit 1; }

[[ -d .git ]] || fail "Extract the whole project ZIP, including the hidden .git folder."
for ref in heads/main heads/feature-book-search tags/v1.0; do
    git show-ref --verify --quiet "refs/$ref" || fail "Missing $ref. Use the original project ZIP."
done
if [[ -n $(git status --porcelain) ]]; then
    git status --short
    fail "Commit any changes you want to publish, then run this script again."
fi
echo "Create an empty repository at https://github.com/new?name=Library-Book-Checker"
echo "Leave the README, .gitignore and license options off."
echo "Copy its HTTPS URL. Do not enter passwords or access tokens here."
read -rp "Repository URL: " dest
dest=${dest%/}
dest=${dest%.git}
[[ $dest =~ ^https://github\.com/[A-Za-z0-9-]+/[A-Za-z0-9_.-]+$ ]] ||
    fail "Use an HTTPS URL such as https://github.com/OWNER/Library-Book-Checker"
repo=${dest##*/}
[[ $repo != . && $repo != .. ]] || fail "Invalid repository name."
[[ ${repo,,} != attendance-calculator ]] || fail "Use a new repository for Question 12."
if git remote get-url origin >/dev/null 2>&1; then
    raw=$(git config --get remote.origin.url)
    [[ ${raw%.git} == "$dest" ]] || fail "A different origin is already set. No changes made."
    [[ -z $(git config --get-all remote.origin.pushurl || :) ]] ||
        fail "A separate push URL is configured. Inspect git remote -v before publishing."
fi
echo "Destination: $dest"
read -rp "Publish main, feature-book-search and v1.0 here? Type YES: " answer
[[ $answer == YES ]] || { echo "Cancelled."; exit 0; }
remote_refs=$(git ls-remote --heads --tags "$dest.git")
if [[ -n $remote_refs ]]; then
    while read -r sha ref; do
        # A repeat run can safely finish a partial upload of this same project.
        case "$ref" in
            refs/heads/main|refs/heads/feature-book-search|refs/tags/v1.0)
                [[ $(git rev-parse "$ref") == "$sha" ]] ||
                    fail "The repository already has different history. Choose an empty one." ;;
            *) fail "The repository already contains other work. Choose an empty one." ;;
        esac
    done <<< "$remote_refs"
fi
if ! git remote get-url origin >/dev/null 2>&1; then
    git remote add origin "$dest.git"
fi
git push -u origin main feature-book-search
git push origin refs/tags/v1.0
for ref in refs/heads/main refs/heads/feature-book-search refs/tags/v1.0; do
    result=$(git ls-remote origin "$ref")
    [[ ${result%%[[:space:]]*} == "$(git rev-parse "$ref")" ]] || fail "Could not verify $ref."
done
echo "Verified both branches and tag v1.0."
echo "Repository link for your report: $dest"
