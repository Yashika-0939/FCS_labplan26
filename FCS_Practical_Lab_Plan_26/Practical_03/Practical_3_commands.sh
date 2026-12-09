#!/bin/bash
# Program 3: Directory Oriented Commands: pwd, cd, mkdir and rmdir
# Yashika Goyal 2610990939
cd ~
mkdir -p ~/dir_lab
cd ~/dir_lab
mkdir -pvm 755 app/build/logs/2026
ls -R app
ls -ld app app/build/logs/2026

ln -s /usr/share/doc link_dir
ls -l
cd link_dir
pwd -L
pwd -P
cd ~/dir_lab
rmdir app          # fails: directory not empty
rmdir -pv app/build/logs/2026
ls
