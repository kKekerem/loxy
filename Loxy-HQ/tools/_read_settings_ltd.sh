#!/bin/bash
for f in \
  /home/developer/aosp/packages/apps/Settings/src/com/android/settings/loxy/ltd/LoxyCardDrawable.java \
  /home/developer/aosp/packages/apps/Settings/src/com/android/settings/loxy/ltd/LoxyHomepageIcons.java \
  /home/developer/aosp/packages/apps/Settings/src/com/android/settings/loxy/ltd/LoxySwitch.java \
  /home/developer/aosp/packages/apps/Settings/src/com/android/settings/loxy/LoxyPageFragment.java \
  /home/developer/aosp/packages/apps/Settings/src/com/android/settings/loxy/LoxyDashboardFragment.java
do
  echo "================ $f ================"
  cat "$f"
done