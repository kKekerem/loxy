set -e
cd ~/aosp
P=out/target/product/begonia
NEW=$P/system/apex/com.android.tethering.capex
date +%T
ls -la --time-style=+%H:%M $NEW
grep -a "bitti rc=" ~/begonia_target_build.log | tail -1
[ $(stat -c %Y $NEW) -gt $(date -d "18:28" +%s) ] || { echo "capex was not rebuilt"; exit 1; }
bash <(tr -d '\r' < /mnt/d/Loxy-HQ/tools/flash/inject_into_image.sh) ~/loxy_work/sysfix/system_raw.img \
    /system/apex/com.android.tethering.capex $NEW ~/loxy_work/sysfix/system_bpffix.img
cp ~/loxy_work/sysfix/system_bpffix.img /mnt/d/Loxy-HQ/flash/begonia_20261029/system_bpffix.img
ls -la /mnt/d/Loxy-HQ/flash/begonia_20261029/system_bpffix.img
date +%T
