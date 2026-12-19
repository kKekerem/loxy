cd ~/aosp/packages/modules/Connectivity
F=bpf/loader/NetBpfLoad.cpp
sed -n 725,800p $F
echo "=== create calls"
grep -n "createMap\|bpf_map_create\|bpf_map__set_type\|bpf_object__load\|libbpf" $F | head -20
echo "=== map type checks in userspace libs"
grep -rn "bpfGetFdMapType\|getMapType" --include=*.h --include=*.cpp --include=*.java ~/aosp/frameworks/libs/net/common/native ~/aosp/packages/modules/Connectivity/staticlibs 2>/dev/null | grep -v test | head
