mkdir -p /mnt/d/Loxy-HQ/flash/begonia_20261029/ionfix
cp ~/loxy_work/ionfix/libion_v30_lib64.so ~/loxy_work/ionfix/libion_v30_lib.so /mnt/d/Loxy-HQ/flash/begonia_20261029/ionfix/
ls -la /mnt/d/Loxy-HQ/flash/begonia_20261029/ionfix/
grep -n "int ion_open" -A12 ~/aosp/system/memory/libion/ion.c 2>/dev/null | head -20
