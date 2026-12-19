cd ~/aosp
F=packages/modules/Connectivity/bpf/loader/NetBpfLoad.cpp
n=$(grep -n "return 41;" $F | head -1 | cut -d: -f1)
sed -n "$n,$((n+40))p" $F
echo "--- netbpfload.rc"
grep -vE "^#|^$" packages/modules/Connectivity/bpf/loader/netbpfload.rc
echo "--- apex rc"
find packages/modules/Connectivity -name "*.rc" | xargs grep -ln "netbpfload" | head
