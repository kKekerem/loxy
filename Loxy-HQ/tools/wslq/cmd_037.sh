set -e
cd ~/aosp
D=device/redmi/begonia
P=out/target/product/begonia
grep -n "find(name)\|iter->second" system/core/libprocessgroup/util/util.cpp | head -3
grep -n "PRODUCT_COPY_FILES" $D/device.mk | head -3
ls -d $D/configs 2>/dev/null || true
