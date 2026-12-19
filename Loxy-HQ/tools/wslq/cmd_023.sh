cd ~/aosp/system/core/init
grep -n "int ueventd_main" ueventd.cpp
sed -n "$(grep -n 'int ueventd_main' ueventd.cpp | cut -d: -f1),+75p" ueventd.cpp
echo "--- GetBootDevices / fstab use"
grep -rn "GetBootDevices\|Using Android DT\|ReadDefaultFstab\|ReadFstabFromDt" devices.cpp ueventd.cpp util.cpp block_dev_initializer.cpp 2>/dev/null | head
grep -n "kDmCreateTimeout\|CreateDevice(.*timeout\|10s\|File-backed" ~/aosp/system/apex/apexd/apexd.cpp | head
echo "--- init.rc early-init 60-112"
sed -n 60,112p ~/aosp/system/core/rootdir/init.rc
grep -rn -A8 "service init_dev_config" ~/aosp/system/core/rootdir/ ~/aosp/system/core/init/*.rc 2>/dev/null | head -12
