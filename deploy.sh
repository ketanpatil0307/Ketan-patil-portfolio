#!/usr/bin/env bash
# Run inside this folder. Needs git and the GitHub CLI (gh auth login done once).
set -e
REPO="ketan-patil-portfolio"
git init -b main
git add .
git commit -m "Add Ketan Patil portfolio"
gh repo create "$REPO" --public --source=. --push
gh api -X POST "repos/$(gh api user -q .login)/$REPO/pages" -f "source[branch]=main" -f "source[path]=/"
echo "Live soon at: https://$(gh api user -q .login).github.io/$REPO/"
