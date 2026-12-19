P=~/aosp/out/target/product/begonia
T=$(mktemp -d)
date +%H:%M:%S
for n in system vendor; do
  ~/aosp/out/host/linux-x86/bin/simg2img $P/$n.img $T/$n.raw && echo "$n $(sha256sum < $T/$n.raw | cut -d' ' -f1) $(stat -c %s $T/$n.raw)"
  rm -f $T/$n.raw
done
rmdir $T
date +%H:%M:%S
