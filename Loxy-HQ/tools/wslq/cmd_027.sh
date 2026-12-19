cd ~/aosp/system/apex/apexd
sed -n 455,535p apexd.cpp
grep -n "Result<DmDevice> CreateDmDevice" -A30 apexd.cpp | grep -n "CreateDevice\|timeout\|ms\|s)" | head
grep -rn "kDmDeviceTimeout\|DeviceMapper::CreateDevice\|CreateDevice(" apexd*.cpp | head
