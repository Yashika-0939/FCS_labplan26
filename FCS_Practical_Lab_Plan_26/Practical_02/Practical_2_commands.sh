#!/bin/bash
# Program 2: Basic Linux Commands: Navigation, File Manipulation and Viewing
# Yashika Goyal 2610990939
cd ~
pwd
mkdir -p ~/linux_lab/docs
cd ~/linux_lab
echo "Line1: linux system administration" > sample.txt
echo "line2: command line interface basics" >> sample.txt
cp -v sample.txt docs/sample_backup.txt
mv -v sample.txt primary.txt
ls -l

cat -n primary.txt
head -n 3 /etc/passwd
whereis ls
ls -lah ~/linux_lab/docs
cd ~
rm -rv ~/linux_lab
ls
