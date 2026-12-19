cd ~/aosp
echo "--- apexd bootstrap logger"
sed -n 30,75p system/apex/apexd/apexd_main.cpp
echo "--- apexd-bootstrap service"
grep -n -A6 "service apexd-bootstrap" system/apex/apexd/apexd.rc
echo "--- ueventd block link logic (A17)"
grep -n "bootdevice\|boot_devices\|boot_part_uuid\|/dev/block/platform\|by-name" system/core/init/devices.cpp | head -40
echo "--- dm/loop wait timeouts in apexd"
grep -rn "WaitForFile\|kLoopDevice\|chrono::seconds\|ms)\|timeout" system/apex/apexd/apexd_loop.cpp system/apex/apexd/apexd.cpp | grep -iv "//" | head -20
