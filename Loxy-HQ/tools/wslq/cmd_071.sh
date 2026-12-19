cd ~/aosp/packages/modules/Connectivity
F=bpf/loader/NetBpfLoad.cpp
sed -n 870,900p $F
echo "=== pinMaps"
n=$(grep -n "^static int pinMaps" $F | cut -d: -f1); sed -n "$n,$((n+30))p" $F
grep -n "writeToMapEntry\|createMap(" $F | head
