cd ~/aosp/packages/modules/Connectivity
f=$(grep -rln "Critical kernel bug - failure to write into index 1" --include=*.cpp . | head -1); echo "file: $f"
n=$(grep -n "Critical kernel bug - failure to write into index 1" $f | cut -d: -f1)
sed -n "$((n-30)),$((n+8))p" $f
echo "--- loxy legacy patches already in this file"
grep -n "Loxy\|isAtLeastKernelVersion(4, 19\|isAtLeastKernelVersion(5, 4\|4.14\|legacy" $f | head -20
echo "--- bpfloader rc"
grep -rn "service bpfloader" --include=*.rc . ~/aosp/system/bpf 2>/dev/null | head
git -C ~/aosp/packages/modules/Connectivity log --oneline -3
