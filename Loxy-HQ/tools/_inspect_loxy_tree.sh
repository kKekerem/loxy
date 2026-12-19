#!/bin/bash
echo "=== 1. vendor/loxy files ==="
find /home/developer/aosp/vendor/loxy -maxdepth 5 -not -path '*/.git*' | sort
echo "=== 2. Settings loxy files ==="
find /home/developer/aosp/packages/apps/Settings -iname "*loxy*" | sort
echo "=== 3. SystemUI loxy files ==="
find /home/developer/aosp/frameworks/base/packages/SystemUI -iname "*loxy*" | sort
echo "=== 4. Launcher3 loxy files ==="
find /home/developer/aosp/packages/apps/Launcher3 -iname "*loxy*" | sort