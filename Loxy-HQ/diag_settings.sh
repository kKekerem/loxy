#!/bin/bash
A=/home/developer/aosp/out/host/linux-x86/bin/adb
$A logcat -c
$A logcat -b crash -c
$A shell am force-stop com.android.settings
$A shell am start -W -n com.android.settings/.Settings
sleep 5
echo "===TOP==="
$A shell dumpsys activity activities | grep -E "topResumedActivity|mResumedActivity" | head
echo "===CRASH==="
$A logcat -d -b crash | head -80
echo "===ERR==="
$A logcat -d '*:E' | grep -iE "settings|AndroidRuntime|FATAL" | head -40
