#!/bin/bash
set -e

SYSIMG="/mnt/c/Users/kkeke/AppData/Local/Android/Sdk/system-images/android-36/loxy_os/x86_64/system.img"
BOOTANIM="/mnt/d/LoxyOS/build_artifacts/bootanimation.zip"
APK_DIR="/mnt/d/LoxyOS/build_artifacts"

echo "=== LOXY OS FAST EROFS INJECTION ==="
sudo losetup -D 2>/dev/null || true
LOOP_DEV=$(sudo losetup -Pf --show "$SYSIMG")
SUPER_DEV="${LOOP_DEV}p2"
echo "Disk: $LOOP_DEV, Super: $SUPER_DEV"

echo "Mounting original product..."
sudo mkdir -p /mnt/orig_product /mnt/mod_product
sudo rm -rf /mnt/mod_product/*
sudo mount -t erofs -o ro,offset=908066816 "$SUPER_DEV" /mnt/orig_product
echo "Copying files to RAM/ext4..."
sudo cp -a /mnt/orig_product/* /mnt/mod_product/
sudo umount /mnt/orig_product

echo "Removing Google bloatware..."
sudo rm -rf /mnt/mod_product/app/YouTube \
            /mnt/mod_product/app/YouTubeMusicPrebuilt \
            /mnt/mod_product/app/Drive \
            /mnt/mod_product/app/Maps \
            /mnt/mod_product/app/PrebuiltGmail \
            /mnt/mod_product/app/Photos

echo "Copying Loxy Bootanimation & Apps..."
sudo cp -f "$BOOTANIM" /mnt/mod_product/media/bootanimation.zip
sudo cp -f "$BOOTANIM" /mnt/mod_product/media/bootanimation-dark.zip

sudo mkdir -p /mnt/mod_product/priv-app/LoxyCamera \
            /mnt/mod_product/priv-app/LoxyCalendar \
            /mnt/mod_product/priv-app/LoxySettings

sudo cp -f "$APK_DIR/LoxyCamera.apk" /mnt/mod_product/priv-app/LoxyCamera/LoxyCamera.apk
sudo cp -f "$APK_DIR/LoxyCalendar.apk" /mnt/mod_product/priv-app/LoxyCalendar/LoxyCalendar.apk
sudo cp -f "$APK_DIR/LoxySettings.apk" /mnt/mod_product/priv-app/LoxySettings/LoxySettings.apk

echo "Running fast mkfs.erofs (-z lz4)..."
sudo rm -f /tmp/new_product.img
sudo mkfs.erofs -z lz4 /tmp/new_product.img /mnt/mod_product/

NEW_SIZE=$(stat -c%s /tmp/new_product.img)
MAX_SIZE=1408266240
echo "New product size: $NEW_SIZE bytes (Limit: $MAX_SIZE bytes)"

if [ "$NEW_SIZE" -gt "$MAX_SIZE" ]; then
    echo "[!] HATA: Image exceeds partition limit!"
    sudo losetup -D
    exit 1
fi

echo "Writing back to super partition with dd..."
sudo dd if=/tmp/new_product.img of="$SUPER_DEV" seek=1773568 bs=512 conv=notrunc status=progress

sudo losetup -D
sudo rm -rf /mnt/mod_product /mnt/orig_product /tmp/new_product.img
echo "=== SUCCESS: LOXY OS INJECTED INTO SYSTEM.IMG ==="
