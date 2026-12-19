cd ~/aosp/system/core/libprocessgroup
grep -rn "Optional\|VENDOR_CGROUPS\|/vendor/etc/cgroups.json\|iter->second = \|kVendorCgroups\|emplace(name" setup/*.cpp cgroup_map.cpp 2>/dev/null | head -20
echo "--- file_list format"
head -3 ~/aosp/out/target/product/begonia/obj/PACKAGING/vendor_intermediates/file_list.txt
grep -c . ~/aosp/out/target/product/begonia/obj/PACKAGING/vendor_intermediates/file_list.txt
grep -n "etc/init/\|etc/vintf" ~/aosp/out/target/product/begonia/obj/PACKAGING/vendor_intermediates/file_list.txt | head -3
