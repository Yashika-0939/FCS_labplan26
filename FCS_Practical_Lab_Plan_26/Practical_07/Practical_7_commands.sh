#!/bin/bash
# Program 7: Basic Git Operations
# Yashika Goyal 2610990939
# Install Git if needed: sudo apt update && sudo apt install git -y
cd ~
git --version
git config --global user.name "Yashika"
git config --global user.email "yashika0939.becse26@chitkara.edu.in"
mkdir -p git_demo
cd git_demo
git init

echo "# Git Fundamentals Demo" > notes.txt
cat > hello.c << 'EOF'
#include <stdio.h>
int main()
{
    printf("Hello Git\n");
    return 0;
}
EOF
git status
git add notes.txt
git add .
git status
git commit -m "Initial commit: Add notes.txt and hello.c"
git status

echo "This lab covers basic Git operations." >> notes.txt
git diff
git add notes.txt
git commit -m "Updated notes.txt with lab summary"
git log --oneline
git log --stat
