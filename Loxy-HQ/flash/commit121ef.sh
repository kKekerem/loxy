#!/bin/bash
# Commits 121e and 121f in frameworks/base (14 Nov morning).
cd /home/developer/aosp/frameworks/base || exit 1
P=packages/SystemUI
F1=$P/src/com/android/systemui/authentication/data/repository/AuthenticationRepository.kt
F2=$P/compose/features/src/com/android/systemui/scene/ui/composable/SceneContainer.kt
grep -q "item 121e" $F1 || { echo "121e missing"; exit 2; }
grep -q "121f" $F2 || { echo "121f missing"; exit 2; }
git add $F1 && git commit -q -F /mnt/d/Loxy-HQ/flash/msg121e.txt -- $F1 || exit 3
git add $F2 && git commit -q -F /mnt/d/Loxy-HQ/flash/msg121f.txt -- $F2 || exit 4
git log -3 --format='%h %s'
