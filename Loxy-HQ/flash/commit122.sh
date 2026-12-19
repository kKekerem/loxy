#!/bin/bash
python3 /mnt/d/Loxy-HQ/flash/fix122.py || exit 1
cd /home/developer/aosp/packages/apps/Launcher3 || exit 1
F=quickstep/src/com/android/quickstep/AbsSwipeUpHandler.java
grep -q "item 122" $F || { echo "122 missing"; exit 2; }
git add $F && git commit -q -F /mnt/d/Loxy-HQ/flash/msg122.txt -- $F || exit 3
git log -1 --format='%h %s'
