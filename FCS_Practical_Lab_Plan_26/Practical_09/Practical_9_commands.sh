#!/bin/bash
# Program 9: GitHub Repository and Remote Synchronisation
# Yashika Goyal 2610990939
# Manual steps first (on the GitHub website):
#   1. Create a new PUBLIC repository named github-sync-demo (no README, no .gitignore, no license).
#   2. Create a personal access token (classic, tick 'repo'). Paste it when Git asks for the password.
REMOTE="${REMOTE:-https://github.com/Yashika-0939/github-sync-demo.git}"

cd ~
mkdir -p github-sync-demo
cd github-sync-demo
git init
echo "# Github synchronization Lab" > README.md
echo "sync complete" > notes.txt
git add .
git commit -m "Initial project setup"
git branch -M main
git remote add origin "$REMOTE"
git remote -v
git push -u origin main

cd ~
git clone "$REMOTE" cloned_project
cd cloned_project
git log --oneline
echo "New line added from second copy." >> README.md
git add README.md
git commit -m "Update README from cloned copy"
git push

cd ~/github-sync-demo
git pull origin main
cat README.md
git log --oneline
