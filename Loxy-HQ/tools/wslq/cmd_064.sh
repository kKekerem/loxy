cd ~/aosp/packages/modules/Connectivity
grep -rn "UBSAN" --include=*.h --include=*.cpp --include=*.c . | head -12
echo "--- libnetd_updatable init / map write failed"
grep -rn "map write failed" --include=*.cpp . | head
f=$(grep -rln "map write failed" --include=*.cpp . | head -1)
n=$(grep -n "map write failed" $f | head -1 | cut -d: -f1)
sed -n "$((n-40)),$((n+5))p" $f
