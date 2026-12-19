#!/bin/bash
set -e
cd /home/developer/aosp
VBMETA="out/target/product/emu64x/vbmeta.img"
PROTO="out/target/product/emu64x/VerifiedBootParams.textproto"
AVB="out/host/linux-x86/bin/avbtool"

SIZE=$($AVB info_image --image "$VBMETA" | grep "Header Block:" -A 5 | grep "Total size:" | awk '{print $3}' | tr -d 'bytes')
DIGEST=$($AVB calculate_vbmeta_digest --image "$VBMETA" --hash_algorithm sha256)

echo "Updating $PROTO:"
echo "SIZE=$SIZE"
echo "DIGEST=$DIGEST"

cat <<EOF > "$PROTO"
major_version: 2
param: "androidboot.vbmeta.size=$SIZE"
param: "androidboot.vbmeta.hash_alg=sha256"
param: "androidboot.vbmeta.digest=$DIGEST"
EOF

cat "$PROTO"
