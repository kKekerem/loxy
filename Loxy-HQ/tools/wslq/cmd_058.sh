W=~/loxy_work/sysfix
H=~/aosp/out/host/linux-x86/bin
pgrep -af "[s]iso|[s]oong_ui" | cut -c1-80; echo "(build procs above, if any)"
$H/debugfs -R "cat /system/etc/init/netbpfload.rc" $W/system_raw.img 2>/dev/null
echo "=== ea_get"
$H/debugfs -R "ea_get /system/etc/init/netbpfload.rc security.selinux" $W/system_raw.img 2>&1 | od -c | head -5
echo "=== stat"
$H/debugfs -R "stat /system/etc/init/netbpfload.rc" $W/system_raw.img 2>&1 | head -4
