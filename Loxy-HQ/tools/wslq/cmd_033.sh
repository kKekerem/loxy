cd ~/aosp
P=out/target/product/begonia
ls -la $P/obj/PACKAGING/vendor_intermediates/ 2>&1 | head
cat $P/obj/PACKAGING/vendor_intermediates/vendor_image_info.txt 2>/dev/null | head -60
echo "--- ninja rule for vendor.img"
N=$(ls -t out/build-*.ninja 2>/dev/null | grep -v -- "-package\|-cleanspec" | head -3); echo "$N"
for n in $N; do grep -n "build_image.*vendor_intermediates\|vendor_image_info.txt" $n | head -3 | cut -c1-600; done
grep -rn "cgroups.json\|task_profiles.json" device/redmi/begonia/*.mk | head
