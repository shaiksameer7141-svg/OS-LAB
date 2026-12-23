#!/bin/bash
# Experiment 3: permissions, users and processes
run() { echo; echo "\$ $*"; eval "$@"; }
mkdir -p "$(dirname "$0")/practice"
WORK=$(mktemp -d "$(cd "$(dirname "$0")" && pwd)/practice/exp3.XXXXXX") || exit 1
cd "$WORK" || exit 1

run "touch file.txt"
run "ls -l"
run "chmod 755 file.txt"
run "ls -l file.txt"
# chown needs your password; press Ctrl+C at the prompt to stop the script
run "sudo chown root file.txt"
run "ls -l file.txt"
run "umask"
run "umask 022"
run "umask"
run "whoami"
run "id"
run "groups"
run "ps"
run "ps -e"
run "ps -ef"
run "ps aux"
run "top -b -n 1 | head -n 20"

set -m   # turn on job control for jobs, bg and fg
run "sleep 30 &"
run "jobs -l"
run "kill %1"
sleep 1
run "sleep 5 &"
run "kill -STOP %+"
sleep 1
run "jobs"
run "bg %+"
run "jobs"
run "fg %+"
