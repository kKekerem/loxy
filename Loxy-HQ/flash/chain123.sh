#!/bin/bash
# 14 Nov: once no other build runs, builds only Launcher3QuickStep with item 123.
L=/home/developer/loxy_launcher_123.log
echo "waiting for build 29 $(date +%T)" > $L
while pgrep -x soong_ui >/dev/null; do sleep 15; done
sleep 5
bash /mnt/d/Loxy-HQ/flash/build_launcher123.sh >> $L 2>&1
echo "=== chain123 done rc=$? $(date +%T)" >> $L
