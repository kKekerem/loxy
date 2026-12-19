#!/bin/bash
cd /home/developer/aosp
export JAVA_HOME=/home/developer/aosp/prebuilts/jdk/jdk21/linux-x86
export PATH=$JAVA_HOME/bin:$PATH
python3 /mnt/d/Loxy-HQ/fast_build_module.py LoxyServices out/fast_loxyservices.ninja || exit 1
APK=out/soong/.intermediates/vendor/loxy/packages/LoxyServices/LoxyServices/android_common/LoxyServices.apk
prebuilts/build-tools/linux-x86/bin/ninja -f out/fast_loxyservices.ninja -j12 $APK 2>&1 | grep -vE "^warn: removing" | tail -n 40
ls -la $APK
