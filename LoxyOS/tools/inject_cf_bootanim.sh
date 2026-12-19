#!/bin/bash
set -e
export PATH=/usr/bin:/bin:/usr/sbin:/sbin:$PATH

PRODUCT_DIR="/home/developer/aosp/out/target/product/vsoc_x86_64/product"
PRODUCT_IMG="/home/developer/aosp/out/target/product/vsoc_x86_64/product.img"
SUPER_IMG="/home/developer/aosp/out/target/product/vsoc_x86_64/super.img"
NEW_BOOTANIM="/mnt/d/LoxyOS/build_artifacts/bootanimation.zip"

echo "=== INJECTING NEW STATIONARY COLOR-CYCLE BOOTANIMATION ==="

# 1. Copy bootanimation into product/media/
mkdir -p "$PRODUCT_DIR/media"
cp -f "$NEW_BOOTANIM" "$PRODUCT_DIR/media/bootanimation.zip"
rm -f "$PRODUCT_DIR/media/bootanimation-dark.zip"
chmod 644 "$PRODUCT_DIR/media/bootanimation.zip"

# Remove duplicate stock apps replaced by Loxy apps
rm -rf "$PRODUCT_DIR/app/Camera2" "$PRODUCT_DIR/app/Calendar" "$PRODUCT_DIR/app/QuickSearchBox"

echo "Copied bootanimation.zip to product/media/ (Size: $(stat -c%s "$PRODUCT_DIR/media/bootanimation.zip") bytes)"

# 2. Check Loxy priv-apps exist in product/priv-app
echo "Checking Loxy priv-apps:"
ls -l "$PRODUCT_DIR/priv-app/Loxy"* || true

# 3. Build new erofs product.img
echo "Building new erofs image..."
rm -f /tmp/new_cf_product.img
mkfs.erofs -z lz4 /tmp/new_cf_product.img "$PRODUCT_DIR"

NEW_SIZE=$(stat -c%s /tmp/new_cf_product.img)
MAX_SIZE=308568064
echo "New product size: $NEW_SIZE bytes (Limit: $MAX_SIZE bytes)"

if [ "$NEW_SIZE" -gt "$MAX_SIZE" ]; then
    echo "[!] ERROR: Size exceeds partition allocation!"
    exit 1
fi

# 4. Copy to product.img
cp -f /tmp/new_cf_product.img "$PRODUCT_IMG"

# 5. Write to super.img at sector 2048 (offset 1048576)
echo "Writing into super.img at sector 2048..."
dd if=/tmp/new_cf_product.img of="$SUPER_IMG" seek=2048 bs=512 conv=notrunc status=progress

# Clean Cuttlefish instance overlays so it boots fresh with new images
echo "Cleaning Cuttlefish overlays..."
rm -f /home/developer/cuttlefish/instances/cvd-1/overlay.img
rm -f /home/developer/cuttlefish/instances/cvd-1/persistent_composite.img

rm -f /tmp/new_cf_product.img
echo "=== INJECTION COMPLETED SUCCESSFULLY! ==="
