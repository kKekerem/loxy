cd ~/aosp/packages/modules/Connectivity
echo "=== BpfHandler::initMaps"
n=$(grep -n "Result<void> BpfHandler::initMaps" bpf/netd/BpfHandler.cpp | cut -d: -f1); sed -n "$n,$((n+40))p" bpf/netd/BpfHandler.cpp
echo "=== BpfNetMaps.java 600-650"
sed -n 600,650p service/src/com/android/server/BpfNetMaps.java
echo "=== BpfNetMaps.java 1360-1395"
sed -n 1360,1395p service/src/com/android/server/BpfNetMaps.java
