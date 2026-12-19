cd ~/aosp
grep -rln "isAtLeastKernelVersion" --include=*.h packages/modules/Connectivity frameworks/libs/net system/bpf 2>/dev/null | head -5
f=$(grep -rln "inline bool isAtLeastKernelVersion\|bool isAtLeastKernelVersion(" --include=*.h packages/modules/Connectivity frameworks/libs/net 2>/dev/null | head -1)
echo "def: $f"; grep -n "namespace\|isAtLeastKernelVersion" $f | head -8
b=$(find packages/modules/Connectivity frameworks/libs/net -path "*bpf/BpfUtils.h" 2>/dev/null | head -1); echo "BpfUtils: $b"; grep -n "#include" $b | head
grep -n "isAtLeastKernelVersion" packages/modules/Connectivity/service/jni/*.cpp | head -5
