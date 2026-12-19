#!/bin/bash
# Starts build 29 once build 28 is flashed and its lock screen probe is done (after28.sh).
export MSYS_NO_PATHCONV=1
L=D:/Loxy-HQ/flash/after28.log
for i in $(seq 1 600); do
  grep -qE "build 28 failed|flash28 failed" $L && { echo "$(date +%T) after28 failed, no build 29"; exit 1; }
  grep -q "lock screen probes (build 28)" $L && grep -q "totals" D:/Loxy-HQ/flash/shade_1114j/stats.txt 2>/dev/null && break
  sleep 30
done
sleep 20
echo "$(date +%T) build 28 flashed and probed; chain 29"
wsl -d aosp-dev -e bash /mnt/d/Loxy-HQ/flash/chain29.sh </dev/null
