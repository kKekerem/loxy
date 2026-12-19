#!/bin/bash
python3 /mnt/d/Loxy-HQ/flash/fix121h.py || exit 1
cd /home/developer/aosp/frameworks/base || exit 1
F=packages/SystemUI/src/com/android/systemui/keyguard/data/repository/KeyguardTransitionRepository.kt
grep -q "item 121h\|items 121b, 121h" $F || { echo "121h missing"; exit 2; }
git add $F && git commit -q -F /mnt/d/Loxy-HQ/flash/msg121h.txt -- $F || exit 3
git log -1 --format='%h %s'
