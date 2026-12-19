#!/bin/bash
n=$(ps -eo args | grep -c '[j]avac \|[K]otlinCompiler')
echo "compiles running: $n"
python3 /mnt/d/Loxy-HQ/flash/fix124.py || exit 1
cd /home/developer/aosp/packages/apps/Launcher3 || exit 1
Q=quickstep/src/com/android
F="$Q/quickstep/AbsSwipeUpHandler.java $Q/launcher3/loxy/LoxyLaunchHandoff.java $Q/launcher3/uioverrides/QuickstepLauncher.java $Q/launcher3/loxy/LoxyMergedLaunch.java"
grep -q "item 124" $Q/quickstep/AbsSwipeUpHandler.java && grep -q "public static void noteTap(" $Q/launcher3/loxy/LoxyLaunchHandoff.java || { echo "124 missing"; exit 2; }
git add $F && git commit -q -F /mnt/d/Loxy-HQ/flash/msg124.txt -- $F || exit 3
git log -1 --format='%h %s'
