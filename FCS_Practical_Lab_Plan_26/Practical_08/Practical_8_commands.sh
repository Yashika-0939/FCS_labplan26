#!/bin/bash
# Program 8: Basic Linux Command Line Operations
# Yashika Goyal 2610990939
cd ~
pwd
ls
ls -l
ls -la
cd /tmp
pwd
cd ~
pwd

mkdir -p ~/cli_lab/notes ~/cli_lab/data
cd ~/cli_lab
touch notes/day1.txt notes/day2.txt data/dataset1.csv
ls -R

echo "Linux Fundamentals - Day 1 Notes" > notes/day1.txt
echo "Linux Fundamentals - Day 2 Notes" > notes/day2.txt
cp notes/day1.txt notes/day1_backup.txt
mv notes/day1_backup.txt data/
mv notes/day2.txt notes/day2_archived.txt
ls -l notes data

cat notes/day1.txt
cat -n notes/day1.txt notes/day2_archived.txt
head -n 5 /etc/passwd
tail -n 5 /etc/passwd
cp --help | head -n 4

cd ~
rm -v ~/cli_lab/data/day1_backup.txt ~/cli_lab/data/dataset1.csv
rmdir -v ~/cli_lab/data
rm -rv ~/cli_lab
ls
