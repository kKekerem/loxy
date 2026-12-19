set -e
cd ~/aosp
P=out/target/product/begonia
W=~/loxy_work/sysfix; mkdir -p $W
date +%T
out/host/linux-x86/bin/simg2img $P/system.img $W/system_raw.img
date +%T
out/host/linux-x86/bin/debugfs -R "features" $W/system_raw.img 2>&1 | head -3
out/host/linux-x86/bin/debugfs -R "stat /system/apex/com.android.tethering.capex" $W/system_raw.img 2>&1 | head -12
out/host/linux-x86/bin/debugfs -R "ea_list /system/apex/com.android.tethering.capex" $W/system_raw.img 2>&1 | head -5
out/host/linux-x86/bin/debugfs -R "stats" $W/system_raw.img 2>&1 | grep -iE "free blocks|block count|Filesystem features|reserved" | head
ls -la $P/system/apex/com.android.tethering.capex
tail -2 ~/begonia_target_build.log
