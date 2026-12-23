#!/bin/bash
# Experiment 1: basic Linux commands
run() { echo; echo "\$ $*"; eval "$@"; }
# Work in a new practice folder so your own files are never touched
mkdir -p "$(dirname "$0")/practice"
WORK=$(mktemp -d "$(cd "$(dirname "$0")" && pwd)/practice/exp1.XXXXXX") || exit 1
cd "$WORK" || exit 1

run "man ls | head -n 20"
run "pwd"
run "ls"
run "ls -l"
run "ls -a"
run "ls -lh"
run "cd"
run "cd .."
run "cd ~"
run "cd /"
run "cd \"$WORK\""
run "mkdir OSLab"
run "mkdir Test"
run "rmdir Test"
run "touch file1.txt"
seq -f "Line %g" 1 15 > file1.txt   # sample text for cat, head, tail
run "cp file1.txt file2.txt"
run "mv file2.txt newfile.txt"
run "rm newfile.txt"
run "cat file1.txt"
run "more file1.txt"
run "head file1.txt"
run "tail file1.txt"
