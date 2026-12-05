#!/bin/bash
# Commit all changes and replace the whole history with a single commit,
# then force-push it, so the remote keeps exactly one commit.
set -euo pipefail
cd "$( cd "$( dirname "$0" )"; pwd )"

MSG="${MSG:-.}"
BRANCH="main"

git checkout --orphan _squash
git add -A
git commit -q -m "$MSG"
git branch -M _squash "$BRANCH"
git push --force origin "$BRANCH"
git --no-pager log --oneline
