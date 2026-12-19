cd ~/aosp/system/core/init
grep -n "androidboot.selinux\|ALLOW_PERMISSIVE\|StatusFromProperty\|SELINUX_PERMISSIVE\|IsEnforcing\|selinux_status" selinux.cpp | head -20
n=$(grep -n "StatusFromProperty()" selinux.cpp | head -1 | cut -d: -f1); sed -n "$n,$((n+30))p" selinux.cpp
grep -n "ALLOW_PERMISSIVE_SELINUX" Android.bp | head
