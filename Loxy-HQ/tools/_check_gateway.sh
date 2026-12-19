#!/bin/bash
grep -n -C 25 "loxy" /home/developer/aosp/packages/apps/Settings/src/com/android/settings/core/gateway/SettingsGateway.java
echo "=== All android:fragment in loxy_*.xml ==="
grep -rn "android:fragment" /home/developer/aosp/packages/apps/Settings/res/xml/loxy_*.xml