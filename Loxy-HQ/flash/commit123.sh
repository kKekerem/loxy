#!/bin/bash
python3 /mnt/d/Loxy-HQ/flash/fix123.py || exit 1
cd /home/developer/aosp/packages/apps/Launcher3 || exit 1
F=quickstep/src/com/android/launcher3/loxy/LoxyAppTransition.java
grep -q "Item 123" $F || { echo "123 missing"; exit 2; }
git add $F && git commit -q -F /mnt/d/Loxy-HQ/flash/msg123.txt -- $F || exit 3
git log -1 --format='%h %s'
