#!/bin/bash
# Practical 12: Virtualization using Oracle VirtualBox
# Yashika Goyal 2610990939
# Manual steps (VirtualBox window): New > name, Linux, Ubuntu (64-bit) > RAM > virtual hard disk (VDI, dynamic)
#   > Start > choose the Ubuntu ISO and install Ubuntu.
# Commands to run inside the Ubuntu virtual machine:
pwd
ls
mkdir lab
cd lab
echo "Virtualization Lab" > test.txt
cat test.txt
uname -a
free -h
