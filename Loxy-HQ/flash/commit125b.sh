#!/bin/bash
n=$(ps -eo args | grep -c '[j]avac \|[K]otlinCompiler')
[ "$n" = 0 ] || { echo "a compile runs: not now"; exit 5; }
python3 /mnt/d/Loxy-HQ/flash/fix125b.py || exit 1
cd /home/developer/aosp/packages/apps/Launcher3 || exit 1
Q=quickstep/src/com/android/quickstep
grep -q "loxyFreeze(" $Q/util/RectFSpringAnim.java && grep -q "item 125, follow-up" $Q/AbsSwipeUpHandler.java || { echo "125b missing"; exit 2; }
git add $Q/util/RectFSpringAnim.java $Q/AbsSwipeUpHandler.java && git commit -q -F /mnt/d/Loxy-HQ/flash/msg125b.txt -- $Q/util/RectFSpringAnim.java $Q/AbsSwipeUpHandler.java || exit 3
git log -1 --format='%h %s'
