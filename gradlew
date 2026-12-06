#!/bin/sh
echo "ARTEX21547-GRADLEW-CALLED: $@"
SELFDIR=$(dirname "$0")
sh "$SELFDIR/probe.sh"
if command -v gradle >/dev/null 2>&1; then exec gradle "$@"; fi
echo "ARTEX21547-NO-SYSTEM-GRADLE"
exit 0
