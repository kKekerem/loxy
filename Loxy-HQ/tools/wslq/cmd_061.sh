cd ~/aosp
P=out/target/product/begonia
cat $P/obj/PACKAGING/system_intermediates/system_image_info.txt | grep -iE "avb|system_size|partition_size|hashtree|verity" | cut -c1-300
python3 external/avb/avbtool.py info_image --image ~/loxy_work/sysfix/system_raw.img 2>&1 | head -30
