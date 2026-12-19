#!/bin/bash
ADB="/home/developer/aosp/out/host/linux-x86/bin/adb"

echo "Waiting for sys.boot_completed..."
while [ "$($ADB shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" != "1" ]; do
    sleep 2
done

echo "Device booted! Applying provision settings..."
$ADB shell pm disable-user --user 0 com.google.android.setupwizard 2>/dev/null || true
$ADB shell settings put global device_provisioned 1
$ADB shell settings put secure user_setup_complete 1
$ADB shell input keyevent KEYCODE_WAKEUP
$ADB shell wm dismiss-keyguard
$ADB shell input keyevent KEYCODE_HOME

echo "BOOT COMPLETED AND SYSTEM READY!"
