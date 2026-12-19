set -e
W=~/loxy_work/gapps_arm64; cd $W
L=~/aosp/out/host/linux-x86/bin
[ -f super.img ] || dd if=system.img of=super.img bs=512 skip=4096 count=$((5179391-4096+1)) status=none
mkdir -p super && $L/lpunpack super.img super/ && ls -la super/
for p in super/product*.img super/system_ext*.img; do echo "== $p: $(file -b $p | cut -c1-60)"; done
ls $L | grep -i "erofs\|lpunpack" | tr '\n' ' '; echo
