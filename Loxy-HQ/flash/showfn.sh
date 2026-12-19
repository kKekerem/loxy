#!/bin/bash
# Prints a Kotlin function from the SystemUI tree: showfn.sh <name regex> [lines after, default 60]
cd /home/developer/aosp/frameworks/base/packages/SystemUI || exit 1
f=$(grep -rlE "fun $1\b" --include=*.kt compose src | head -1)
echo "== $f"
grep -nE -A"${2:-60}" "fun $1\b" "$f" | head -$(( ${2:-60} + 2 ))
