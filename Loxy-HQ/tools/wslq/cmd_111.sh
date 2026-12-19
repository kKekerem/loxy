set -e
W=~/loxy_work/gapps_arm64; cd $W
P=/mnt/d/Loxy-HQ/tools/flash/lp_extract.py
python3 <(tr -d '\r' < $P) super.img super
python3 <(tr -d '\r' < $P) super.img super product system_ext
for p in super/product.img super/system_ext.img; do echo "== $p: $(file -b $p | cut -c1-70)"; done
E=~/aosp/out/host/linux-x86/bin
rm -rf prod && mkdir prod
if file -b super/product.img | grep -qi erofs; then $E/fsck.erofs --extract=prod super/product.img >/dev/null; else debugfs -R "rdump / prod" super/product.img >/dev/null 2>&1; fi
ls prod/app prod/priv-app | tr '\n' ' '; echo
du -sh prod/app/* prod/priv-app/* 2>/dev/null | sort -h | tail -40
