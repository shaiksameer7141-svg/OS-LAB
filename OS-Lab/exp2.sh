#!/bin/bash
# Experiment 2: utility and text commands
run() { echo; echo "\$ $*"; eval "$@"; }
mkdir -p "$(dirname "$0")/practice"
WORK=$(mktemp -d "$(cd "$(dirname "$0")" && pwd)/practice/exp2.XXXXXX") || exit 1
cd "$WORK" || exit 1

run 'date "+%d-%m-%Y"'
run 'date "+%H:%M:%S"'
run 'date "+%A"'
run 'date "+%B"'
run 'date "+%Y"'
run 'date "+%I:%M:%S %p"'
run "cal"
run "cal 2026"
run "who"
run "whoami"
run 'echo "Hello Students"'
run 'echo -e "Welcome to Linux\nOperating Systems Lab"'
run 'echo -e "Name\tBranch"'
run 'echo $HOME'
run 'echo $USER'
run 'echo -n "Hello"'; echo
run 'echo $SHELL'
run "clear"
# History is off inside scripts, so switch it on for this run
HISTFILE="$WORK/.history"; set -o history
run "history"
set +o history
run 'echo -e "Welcome to Linux\nOperating Systems Lab\nLearning Linux Commands" > file1.txt'
for o in "" -l -w -c -m -L; do run "wc $o file1.txt"; done
run 'echo -e "Mango\nApple\nOrange\nBanana\nApple" > fruits.txt'
run "cat fruits.txt"
for o in "" -r -u -f; do run "sort $o fruits.txt"; done
run 'echo -e "50\n10\n30\n20\n40" > numbers.txt'
run "sort -n numbers.txt"
run 'echo -e "Ravi CSE\nPriya AIML\nRahul CSE\nAnjali ECE\nKiran AIML" > students.txt'
for o in "" -i -n -c -v -w -o; do run "grep $o CSE students.txt"; done
run 'find . -name "file1.txt"'
run 'find . -name "*.txt"'
run "find . -type f"
run "find . -type d"
run 'find . -iname "FILE1.TXT"'
