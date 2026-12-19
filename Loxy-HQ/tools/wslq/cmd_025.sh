cd ~/aosp/system/apex/apexd
grep -n "File-backed\|veritymode\|kDmCreate\|CreateDevice\|WaitForFile\|use_dm\|IsVerityEnforced\|ShouldUseDm\|kBlockApex" apexd.cpp apexd_verity.cpp apexd_mount.cpp 2>/dev/null | head -30
n=$(grep -n "File-backed" apexd.cpp | head -1 | cut -d: -f1); [ -n "$n" ] && sed -n "$((n-25)),$((n+10))p" apexd.cpp
grep -rn "CreateDevice\|WaitForFile\|timeout" ~/aosp/system/core/fs_mgr/libdm/dm.cpp | head -12
