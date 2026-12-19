#!/bin/bash
python3 /mnt/d/Loxy-HQ/flash/fix124d.py || exit 1
cd /home/developer/aosp/packages/apps/Launcher3 || exit 1
F=quickstep/src/com/android/quickstep/AbsSwipeUpHandler.java
grep -q "loxyFinishMergeOnExit(" $F || { echo "124d missing"; exit 2; }
git add $F && git commit -q -F /mnt/d/Loxy-HQ/flash/msg124d.txt -- $F || exit 3
git log -1 --format='%h %s'
