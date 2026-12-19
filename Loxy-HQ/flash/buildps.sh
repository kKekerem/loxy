#!/bin/bash
# What the running build is doing now: the longest-running compile jobs (name + target module).
ps -eo etimes=,pcpu=,args= --sort=-pcpu | grep -E "java|kotlin|r8|d8|aapt2|turbine|metalava|soong_build|javac|zip2zip|merge_zips|soong_zip|siso" | grep -v -E "grep|buildps" | head -8 | while read -r t c rest; do
  mod=$(echo "$rest" | grep -oE "intermediates/[^ ]*" | head -1 | cut -d/ -f2-5)
  tool=$(echo "$rest" | awk '{print $1}' | xargs basename 2>/dev/null)
  printf "%6ss cpu%5s %-22s %s\n" "$t" "$c" "${tool:0:22}" "$mod"
done
