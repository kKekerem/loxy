P=~/aosp/out/target/product/begonia
date +%H:%M:%S
for n in system vendor; do
  echo "$n $(~/aosp/out/host/linux-x86/bin/simg2img $P/$n.img /dev/stdout | sha256sum | cut -d' ' -f1)"
done
date +%H:%M:%S
