cd /home/developer/aosp
find vendor/loxy/packages/LoxyServices -newer out/soong/.intermediates/vendor/loxy/packages/LoxyServices/LoxyServices/android_common/LoxyServices.apk -type f | head
ls -la --time-style=full-iso vendor/loxy/packages/LoxyServices/src/com/loxy/services/island/ | head -20
ADB=/home/developer/aosp/out/host/linux-x86/bin/adb
$ADB shell dumpsys package com.loxy.services < /dev/null | grep -E "lastUpdateTime|versionName" 
$ADB shell dumpsys activity services com.loxy.services < /dev/null | head -20
