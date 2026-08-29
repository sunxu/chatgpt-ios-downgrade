#!/usr/bin/env bash
set -euo pipefail

REPO="${REPO:-sunxu/chatgpt-ios-downgrade}"
BRANCH="${BRANCH:-main}"
MESSAGE="${MESSAGE:-docs: add ChatGPT iOS downgrade guide}"

if ! command -v git >/dev/null 2>&1; then
  echo "git is required."
  exit 1
fi

if command -v gh >/dev/null 2>&1; then
  if ! gh auth status >/dev/null 2>&1; then
    echo "GitHub CLI is installed but not authenticated."
    echo "Run: gh auth login"
    exit 1
  fi
fi

git init
git branch -M "$BRANCH"

if ! git remote get-url origin >/dev/null 2>&1; then
  git remote add origin "https://github.com/$REPO.git"
fi

git add README.md README_EN.md .gitignore LICENSE scripts

if git diff --cached --quiet; then
  echo "No changes to commit."
  exit 0
fi

git commit -m "$MESSAGE"
git push -u origin "$BRANCH"

echo
echo "Published:"
echo "https://github.com/$REPO"
