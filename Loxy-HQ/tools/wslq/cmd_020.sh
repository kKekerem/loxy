cd ~/aosp/system/apex/apexd
sed -n 500,560p apexd_loop.cpp
echo ......
sed -n 635,665p apexd_loop.cpp
echo "--- init.rc early-init order"
grep -n "on early-init\|start ueventd\|apexd-bootstrap\|wait_for_coldboot\|exec_start" ~/aosp/system/core/rootdir/init.rc | head -12
grep -n "wait_for_coldboot_done\|early-init" ~/aosp/system/core/init/init.cpp | head
