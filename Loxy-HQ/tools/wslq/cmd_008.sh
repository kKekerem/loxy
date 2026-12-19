cd ~/aosp
grep -rn "bootanimation" vendor/loxy/config/*.mk device/redmi/begonia/*.mk 2>/dev/null | head
find vendor/loxy -iname "bootanimation*" 2>/dev/null | head
ls -la out/target/product/begonia/product/media/bootanimation.zip out/target/product/begonia/system/media/bootanimation.zip 2>&1 | head
