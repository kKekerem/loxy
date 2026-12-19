cd ~/aosp
find vendor/xiaomi device/redmi -iname "libion*.so" 2>/dev/null | head
grep -rn "libion" device/redmi/begonia/*.mk device/redmi/begonia/*.bp vendor/xiaomi/begonia/*.mk 2>/dev/null | head
for f in $(find vendor/xiaomi -iname "libion*.so" 2>/dev/null); do echo "== $f $(stat -c %s $f) $(strings $f | grep -cE '^ion_custom_ioctl$') custom"; done
strings out/target/product/begonia/vendor/lib64/libion_ulit.so 2>/dev/null | grep -E "^ion_custom_ioctl$" && echo "ulit exports ion_custom_ioctl"
ls -la out/target/product/begonia/vendor/lib64/libion* 
