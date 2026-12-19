set -e
cd ~/aosp
H=$PWD/out/host/linux-x86/bin
W=~/loxy_work/ionfix; cd $W
M=$W/miui_system_raw.img
V=/system/apex/com.android.vndk.current
$H/debugfs -R "ls $V" $M 2>/dev/null | tr -s ' ' '\n' | grep -v "^$" | head
for d in lib lib64; do $H/debugfs -R "dump $V/$d/libion.so $W/libion_v30_$d.so" $M 2>/dev/null; done
ls -la libion_v30_*.so; md5sum libion_v30_*.so
strings libion_v30_lib64.so | grep -E "^ion_custom|^ion_is_legacy|^ion_open|^liblog|^libc"
echo "--- current loxy vendor libion exports"
strings ~/aosp/out/target/product/begonia/vendor/lib64/libion.so | grep -E "^ion_custom|^ion_is_legacy|^ion_open"
