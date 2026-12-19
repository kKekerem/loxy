#!/bin/bash
# Applies and commits 121g in frameworks/base (14 Nov morning).
python3 /mnt/d/Loxy-HQ/flash/fix121g.py || exit 1
cd /home/developer/aosp/frameworks/base || exit 1
P=packages/SystemUI
F1=$P/src/com/android/systemui/loxy/lockscreen/LoxyCanvasLayer.kt
F2=$P/compose/features/src/com/android/systemui/keyguard/ui/composable/elements/LockscreenRootElementProvider.kt
grep -q "item 121g" $F1 && grep -q "item 121g" $F2 || { echo "121g missing"; exit 2; }
git add $F1 $F2 && git commit -q -F /mnt/d/Loxy-HQ/flash/msg121g.txt -- $F1 $F2 || exit 3
git log -1 --format='%h %s'
