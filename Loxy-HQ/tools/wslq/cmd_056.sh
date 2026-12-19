cd ~/aosp/packages/modules/Connectivity
grep -rln "service bpfloader" --include="*rc*" . | grep -v initrc-doc
for f in $(grep -rln "service bpfloader" --include="*rc*" . | grep -v initrc-doc); do echo "== $f"; grep -vE "^#|^$" $f; done
grep -rn "netbpfload.*rc\|init_rc" bpf/loader/Android.bp | head
ls ~/aosp/out/target/product/begonia/system/etc/init/ | grep -iE "bpf|netd" 
