#!/bin/bash
set -e

SYSIMG="/mnt/c/Users/kkeke/AppData/Local/Android/Sdk/system-images/android-36/loxy_os/x86_64/system.img"
BOOTANIM="/mnt/d/LoxyOS/build_artifacts/bootanimation.zip"
APK_DIR="/mnt/d/LoxyOS/build_artifacts"

echo "======================================================================="
echo "       LOXY OS: SYSTEM.IMG PRODUCT ENJEKSIYONU (EROFS)"
echo "======================================================================="

# 1. Setup loop device
echo "[1/7] Loop cihazi baglaniyor..."
sudo losetup -D
LOOP_DEV=$(sudo losetup -Pf --show "$SYSIMG")
echo "  Ana disk: $LOOP_DEV"
SUPER_DEV="${LOOP_DEV}p2"
echo "  Super bolumu: $SUPER_DEV"

# 2. Check if mod_product already has files, if not copy
if [ ! -d "/mnt/mod_product/app" ]; then
    echo "[2/7] Orijinal product bolumu okunuyor..."
    sudo mkdir -p /mnt/orig_product /mnt/mod_product
    sudo mount -t erofs -o ro,offset=908066816 "$SUPER_DEV" /mnt/orig_product
    echo "[3/7] Dosyalar calisma dizinine cikariliyor..."
    sudo cp -a /mnt/orig_product/* /mnt/mod_product/
    sudo umount /mnt/orig_product
else
    echo "[2-3/7] mod_product dizini hazir, mevcut veriler kullaniliyor..."
fi

# 4. Remove heavy Google bloatware apps to fit partition and clean OS
echo "[4/7] Google sisme uygulamalari (Bloatware) temizleniyor..."
sudo rm -rf /mnt/mod_product/app/YouTube \
            /mnt/mod_product/app/YouTubeMusicPrebuilt \
            /mnt/mod_product/app/Drive \
            /mnt/mod_product/app/Maps \
            /mnt/mod_product/app/PrebuiltGmail \
            /mnt/mod_product/app/Photos

# 5. Inject Loxy OS Boot Animation & System Apps
echo "[5/7] Loxy OS 60 FPS Bootanimasyonu ve sistem uygulamalari enjekte ediliyor..."
sudo cp -f "$BOOTANIM" /mnt/mod_product/media/bootanimation.zip
sudo cp -f "$BOOTANIM" /mnt/mod_product/media/bootanimation-dark.zip

sudo mkdir -p /mnt/mod_product/priv-app/LoxyCamera
sudo mkdir -p /mnt/mod_product/priv-app/LoxyCalendar
sudo mkdir -p /mnt/mod_product/priv-app/LoxySettings

sudo cp -f "$APK_DIR/LoxyCamera.apk" /mnt/mod_product/priv-app/LoxyCamera/LoxyCamera.apk
sudo cp -f "$APK_DIR/LoxyCalendar.apk" /mnt/mod_product/priv-app/LoxyCalendar/LoxyCalendar.apk
sudo cp -f "$APK_DIR/LoxySettings.apk" /mnt/mod_product/priv-app/LoxySettings/LoxySettings.apk

# 6. Rebuild EROFS Image with fast lz4 compression
echo "[6/7] Yeni EROFS product.img derleniyor..."
sudo rm -f /tmp/new_product.img
sudo mkfs.erofs -z lz4 /tmp/new_product.img /mnt/mod_product/
NEW_SIZE=$(stat -c%s /tmp/new_product.img)
MAX_SIZE=1408266240

echo "  Yeni product boyutu: $NEW_SIZE bayt (Limit: $MAX_SIZE bayt)"
if [ "$NEW_SIZE" -gt "$MAX_SIZE" ]; then
    echo "[!] HATA: Yeni bolum izin verilen alandan buyuk!"
    sudo losetup -D
    exit 1
fi

# 7. Write back into super partition
echo "[7/7] Yeni product bolumu super partition icine yaziliyor..."
sudo dd if=/tmp/new_product.img of="$SUPER_DEV" seek=1773568 bs=512 conv=notrunc status=progress

# Cleanup
echo "Temizlik yapiliyor..."
sudo losetup -D
sudo rm -rf /mnt/mod_product /mnt/orig_product /tmp/new_product.img

echo "======================================================================="
echo "[TAMAMLANDI] Loxy OS basariyla system.img icine yerlestirildi!"
echo "======================================================================="
