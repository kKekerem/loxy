set -e
O=/mnt/d/Loxy-HQ/flash/begonia_20261029
cp $O/loxy_boot_verbose.img $O/loxy_verbose_as_recovery.img
python3 ~/aosp/external/avb/avbtool.py add_hash_footer --image $O/loxy_verbose_as_recovery.img \
  --partition_name recovery --partition_size 67108864 --algorithm NONE
python3 ~/aosp/external/avb/avbtool.py info_image --image $O/loxy_verbose_as_recovery.img | head -8
ls -la $O/loxy_verbose_as_recovery.img
