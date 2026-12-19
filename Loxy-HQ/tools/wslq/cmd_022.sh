cd ~/aosp
grep -n "InitLogging\|KernelLogger\|StderrLogger\|LogdLogger\|int main" system/apex/apexd/apexd_main.cpp
P=out/target/product/begonia
echo "--- ueventd rc files in images"
ls -la $P/system/etc/ueventd.rc $P/vendor/etc/ueventd.rc $P/vendor/ueventd.rc $P/odm/etc/ueventd.rc 2>&1
grep -vE "^#|^$|^/dev|^/sys" $P/vendor/etc/ueventd.rc 2>/dev/null | head -20
grep -vE "^#|^$|^/dev|^/sys" $P/system/etc/ueventd.rc | head -20
echo "--- bootstrap apex list"
ls $P/system/apex/ | head -60
