#!/bin/bash
# 14 Nov: once build 29 (soong_ui) has exited, builds only Launcher3QuickStep with item 122.
L=/home/developer/loxy_launcher_122.log
echo "waiting for build 29 $(date +%T)" > $L
while pgrep -x soong_ui >/dev/null; do sleep 15; done
sleep 5
bash /mnt/d/Loxy-HQ/flash/build_launcher122.sh >> $L 2>&1
echo "=== chain122 done rc=$? $(date +%T)" >> $L
