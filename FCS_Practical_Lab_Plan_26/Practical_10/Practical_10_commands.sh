#!/bin/bash
# Practical 10: Cloud Service Models: IaaS, PaaS and SaaS
# Yashika Goyal 2610990939
# Manual steps (in the browser, not commands):
#   Part A (IaaS): Google Cloud Console > Compute Engine > VM instances > Create instance (Ubuntu), then click SSH.
#   Part B (PaaS): open Google App Engine (cloud.google.com/appengine).
#   Part C (SaaS): open Google Docs, create a document, type, save and share it.
# Commands for Part A (run on the cloud VM terminal):
pwd
ls
mkdir cloudlab
cd cloudlab
echo "Hello Cloud" > test.txt
cat test.txt
