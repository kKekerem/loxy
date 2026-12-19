I=~/loxy_work/_miui/system.img
file -b $I | cut -c1-80
for d in /system/lib /system/lib64 /system/system_ext/lib /system/system_ext/lib64 /system/apex/com.android.vndk.current/lib /system/apex/com.android.vndk.current/lib64 /system/apex/com.android.vndk.v30/lib64; do
  debugfs -R "ls -p $d" $I 2>/dev/null | awk -F/ '{print $6}' | grep -E "protobuf-cpp-(full|lite)-3.9.1|keymaster_attestation|xiaomi.hardware.(misys|vsimapp|citsensorservice)|sensorndkbridge|libmedia_helper" | sed "s|^|$d/|"
done
