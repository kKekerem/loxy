set -e
M=~/loxy_work/_miui
[ -s $M/system_raw.img ] || ~/aosp/out/host/linux-x86/bin/simg2img $M/system.img $M/system_raw.img
I=$M/system_raw.img
file -b $I | cut -c1-60
for d in /system/lib /system/lib64 /system/system_ext/lib /system/system_ext/lib64 /system/apex/com.android.vndk.current/lib /system/apex/com.android.vndk.current/lib64; do
  debugfs -R "ls -p $d" $I 2>/dev/null | awk -F/ '{print $6}' | grep -E "protobuf-cpp-(full|lite)-3.9.1|keymaster_attestation|xiaomi.hardware.(misys|vsimapp|citsensorservice)|sensorndkbridge" | sed "s|^|$d/|" || true
done
debugfs -R "ls -p /system/apex" $I 2>/dev/null | awk -F/ '{print $6}' | grep -i vndk || true
