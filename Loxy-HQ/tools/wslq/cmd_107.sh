cd ~/aosp
W=~/loxy_work/sysfix
ls -la $W/
for f in /system/etc/init/loxy_bootwatch.rc /system/bin/loxy_bootprobe.sh /system/etc/init/netbpfload.rc; do echo "== $f"; debugfs -R "stat $f" $W/system_final_raw.img 2>/dev/null | head -3; done
debugfs -R "cat /system/etc/init/netbpfload.rc" $W/system_final_raw.img 2>/dev/null | head -40
debugfs -R "ls -l /system/etc/init" $W/system_final_raw.img 2>/dev/null | grep -i loxy
