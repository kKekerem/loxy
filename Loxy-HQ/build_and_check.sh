#!/bin/bash
set -e
cd /home/developer/aosp
export JAVA_HOME=/home/developer/aosp/prebuilts/jdk/jdk21/linux-x86
export PATH=$JAVA_HOME/bin:$PATH

echo "=== 1. Building Settings.apk ==="
prebuilts/build-tools/linux-x86/bin/ninja -f out/fast_settings.ninja -j12 out/soong/.intermediates/packages/apps/Settings/Settings/android_common/Settings.apk 2>&1 | grep -vE "^warn: removing" | tail -n 25

echo "=== Settings.apk built successfully! ==="
