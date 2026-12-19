cd ~/aosp/system/apex/apexd
sed -n 40,135p apexd_mount.cpp
echo "--- where verity/dm is chosen at activation"
grep -n "verity\|Verity" apexd.cpp | sed -n 1,40p
f=$(find ~/aosp/system/core/fs_mgr ~/aosp/system/core/libdm ~/aosp/system/extras -name "dm.cpp" -path "*libdm*" 2>/dev/null | head -1); echo "libdm: $f"
[ -n "$f" ] && grep -n "WaitForFile\|timeout_ms\|CreateDevice" $f | head
