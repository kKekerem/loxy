cd ~/aosp/packages/modules/Connectivity
grep -n "void BpfHandler::mapLockTest\|mapLockTest" bpf/netd/BpfHandler.cpp | head -3
n=$(grep -n "^void BpfHandler::mapLockTest\|^static void mapLockTest\|void mapLockTest" bpf/netd/BpfHandler.cpp | head -1 | cut -d: -f1); [ -n "$n" ] && sed -n "$n,$((n+25))p" bpf/netd/BpfHandler.cpp
echo "=== other array-map writers in BpfNetMaps init path"
grep -n "throw new IllegalStateException(\"Failed to\|updateEntry(" service/src/com/android/server/BpfNetMaps.java | head -30
grep -n "^import android.system.OsConstants\|^import static android.system.OsConstants" service/src/com/android/server/BpfNetMaps.java | head
