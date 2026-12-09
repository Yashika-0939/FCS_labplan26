#!/bin/bash
# Practical 13: System Performance Monitoring in Linux
# Yashika Goyal 2610990939
# If a command is missing:  sudo apt update && sudo apt install htop sysstat -y
top -b -n 1 | head -n 7      # live version: top  (press q to exit)
# htop                       # interactive, press F10 to exit (run it by hand)
vmstat
vmstat 2 3                   # report every 2 seconds, 3 times
iostat
iostat 2 3
free -h
