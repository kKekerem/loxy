#!/bin/bash
# MIUI recovery (OTA) package -> fastboot images: system.img / vendor.img (sparse).
set -e
SRC=${1:-/mnt/d/Loxy-HQ/flash/miui}
W=/home/developer/loxy_work/_miui
B=/home/developer/aosp/out/host/linux-x86/bin
mkdir -p $W
for p in vendor system; do
    echo "== $p"
    $B/brotli -d -f -o $W/$p.new.dat $SRC/$p.new.dat.br
    python3 /mnt/d/Loxy-HQ/tools/flash/sdat2img.py $SRC/$p.transfer.list $W/$p.new.dat $W/$p.raw.img
    rm -f $W/$p.new.dat
    $B/img2simg $W/$p.raw.img $W/$p.img
    rm -f $W/$p.raw.img
    cp $W/$p.img $SRC/$p.img
    ls -la $SRC/$p.img
done
echo DONE
