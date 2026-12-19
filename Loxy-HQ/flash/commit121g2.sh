#!/bin/bash
n=$(ps -eo args | grep -c '[K]otlinCompiler\|[k]otlinc ')
echo "kotlin compiles running: $n"
python3 /mnt/d/Loxy-HQ/flash/fix121g2.py || exit 1
cd /home/developer/aosp/frameworks/base || exit 1
P=packages/SystemUI
F1=$P/src/com/android/systemui/loxy/lockscreen/LoxyCanvasLayer.kt
F2=$P/compose/features/src/com/android/systemui/keyguard/ui/composable/elements/LockscreenRootElementProvider.kt
grep -q "covered: () -> Boolean" $F1 && grep -q "covered = { loxyCovered.value }" $F2 || { echo "121g2 missing"; exit 2; }
git add $F1 $F2 && git commit -q -F /mnt/d/Loxy-HQ/flash/msg121g2.txt -- $F1 $F2 || exit 3
git log -1 --format='%h %s'
