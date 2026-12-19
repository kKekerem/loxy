P=~/aosp/out/target/product/begonia
for f in $P/system/etc/cgroups.json $P/vendor/etc/cgroups.json; do echo "=== $f"; cat $f 2>&1; done
echo "=== where do they come from"
grep -rln "blkio" ~/aosp/device/redmi/begonia ~/aosp/system/core/libprocessgroup/profiles 2>/dev/null | head
