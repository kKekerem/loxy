cd ~/aosp/system/core/libprocessgroup
sed -n 125,215p setup/cgroup_map_write.cpp
grep -rn "CGROUPS_DESC_VENDOR_FILE" -A4 setup/cgroup_map_write.cpp ../libprocessgroup/*.cpp 2>/dev/null | head -20
grep -rn "Optional" util/*.cpp setup/*.cpp 2>/dev/null | head
