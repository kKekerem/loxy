cd ~/aosp
F=packages/modules/Connectivity/bpf/loader/NetBpfLoad.cpp
n=$(grep -n "mainline_done" $F | head -1 | cut -d: -f1)
sed -n "$n,$((n+45))p" $F
echo "--- who starts bpfloader"
grep -rn "bpfloader\|bpf.progs_loaded\|load_bpf_programs" system/core/rootdir/init.rc | head
grep -rn "service bpfloader" -A12 packages/modules/Connectivity/bpf/loader/*.rc packages/modules/Connectivity/Tethering/apex/*.rc 2>/dev/null | head -30
