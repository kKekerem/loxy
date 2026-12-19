cd ~/aosp/system/core/init
sed -n 225,290p devices.cpp
echo "......"
sed -n 530,590p devices.cpp
echo "--- loop device node naming in apexd"
grep -n "/dev/block/loop\|/dev/loop\|kLoopPrefix\|loop%d\|\"loop\"" ~/aosp/system/apex/apexd/apexd_loop.cpp | head
echo "--- ueventd.rc in system and vendor (loop/dm lines)"
grep -n "loop\|device-mapper\|dm-" ~/aosp/out/target/product/begonia/system/etc/ueventd.rc ~/aosp/out/target/product/begonia/vendor/etc/ueventd.rc 2>/dev/null | head
