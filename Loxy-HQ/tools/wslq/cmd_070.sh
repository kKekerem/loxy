cd ~/aosp/packages/modules/Connectivity
F=bpf/loader/NetBpfLoad.cpp
echo "=== createMaps body 800-870"; sed -n 800,870p $F
echo "=== libbpf path 1140-1160"; sed -n 1140,1160p $F
echo "=== 1265-1312"; sed -n 1265,1312p $F
grep -n "^#include\|writeToMapEntry\|^static int api_level_full\|^bool isAtLeastKernelVersion\|isLegacy" $F | head -40
