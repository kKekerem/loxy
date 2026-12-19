#!/bin/bash
for f in \
  /home/developer/aosp/vendor/loxy/lib/LoxyCommon/src/com/loxy/common/LoxyDesign.java \
  /home/developer/aosp/vendor/loxy/lib/LoxyCommon/src/com/loxy/common/LoxyKeys.java \
  /home/developer/aosp/vendor/loxy/packages/LoxyServices/src/com/loxy/services/FirstBoot.java \
  /home/developer/aosp/vendor/loxy/packages/LoxyServices/src/com/loxy/services/ThemeController.java \
  /home/developer/aosp/vendor/loxy/packages/LoxyServices/src/com/loxy/services/ScaleController.java
do
  echo "================ $f ================"
  cat "$f"
done