set -e
W=~/loxy_work/sysfix
H=~/aosp/out/host/linux-x86/bin
# keep the original first line: NetBpfLoad parses the api level from it
$H/debugfs -R "cat /system/etc/init/netbpfload.rc" $W/system_raw.img 2>/dev/null | head -1 > $W/netbpfload.rc
echo "" >> $W/netbpfload.rc
tr -d '\r' < /mnt/d/Loxy-HQ/tools/flash/loxy_netbpfload_414.rc >> $W/netbpfload.rc
head -3 $W/netbpfload.rc
date +%T
bash <(tr -d '\r' < /mnt/d/Loxy-HQ/tools/flash/inject_into_image.sh) $W/system_raw.img \
    /system/etc/init/netbpfload.rc $W/netbpfload.rc $W/system_bpfrc.img
cp $W/system_bpfrc.img /mnt/d/Loxy-HQ/flash/begonia_20261029/system_bpfrc.img
ls -la /mnt/d/Loxy-HQ/flash/begonia_20261029/system_bpfrc.img
date +%T
