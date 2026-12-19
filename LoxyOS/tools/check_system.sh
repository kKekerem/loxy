#!/bin/bash
set -e
export PATH=/usr/sbin:/sbin:/usr/bin:/bin:$PATH

SYSIMG="/mnt/c/Users/kkeke/AppData/Local/Android/Sdk/system-images/android-36/loxy_os/x86_64/system.img"
losetup -D || true
LOOP=$(losetup -Pf --show "$SYSIMG")
echo "Loop device: $LOOP"

mkdir -p /mnt/chk_system /mnt/chk_product

# Mount product (offset 908066816)
if mount -t erofs -o ro,offset=908066816 "${LOOP}p2" /mnt/chk_product 2>/dev/null; then
    echo "Product mounted successfully!"
    echo "Media files in product:"
    ls -la /mnt/chk_product/media/ || true
    echo "Loxy priv-apps:"
    ls -la /mnt/chk_product/priv-app/Loxy* || true
    umount /mnt/chk_product
fi

# Check system partition (offset 0 or where erofs magic is)
echo "Checking system at offset 0..."
if mount -t erofs -o ro "${LOOP}p2" /mnt/chk_system 2>/dev/null; then
    echo "System mounted successfully at offset 0!"
    echo "Media files in system:"
    ls -la /mnt/chk_system/media/ 2>/dev/null || echo "No /system/media"
    echo "Build prop display id:"
    grep -i "ro.build.display.id" /mnt/chk_system/build.prop 2>/dev/null || true
    umount /mnt/chk_system
else
    echo "Offset 0 is not direct erofs, checking with file/blkid..."
    blkid "${LOOP}p2" || true
fi

losetup -D
