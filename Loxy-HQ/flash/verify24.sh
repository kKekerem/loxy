#!/bin/bash
# Checks build 24 (13 Nov afternoon): GMS provider fix (57), clock placement (111b), AOD line (23b).
P=~/aosp/out/target/product/begonia
dex() { unzip -p "$1" 'classes*.dex' 2>/dev/null | grep -ac "$2"; }
F=$P/system/framework/framework.jar
echo "framework.jar $(date -r $F '+%d %H:%M')  57 provider skip: $(dex $F 'Skipping provider without an authority')"
S=$(find $P/system_ext $P/system/system_ext -name SystemUI.apk 2>/dev/null | head -1)
echo "SystemUI $(date -r "$S" '+%d %H:%M')  23 AOD charging: $(dex $S 'LoxyCanvasView\$Spark')"
for f in system.img vendor.img; do [ -f $P/$f ] && echo "$f $(date -r $P/$f '+%d %H:%M') $(stat -c %s $P/$f)"; done
