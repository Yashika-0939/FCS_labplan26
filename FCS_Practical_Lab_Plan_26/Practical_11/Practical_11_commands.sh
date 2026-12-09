#!/bin/bash
# Practical 11: Cloud Based Virtual Machine and Basic Linux Operations
# Yashika Goyal 2610990939
# Manual steps: Google Cloud Console > Compute Engine > VM instances > Create instance
#   (name cloud-lab-vm, Ubuntu Linux, small machine type, default network), then click SSH.
# Commands to run on the VM terminal:
pwd
ls
mkdir cloudlab
cd cloudlab
echo "Cloud Computing Lab" > test.txt
cat test.txt
whoami
free -h
df -h /
uname -a
