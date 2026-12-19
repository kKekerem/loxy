#!/bin/bash
set -e
sudo chmod 666 /dev/kvm 2>/dev/null || true
ulimit -n 65536 2>/dev/null || true

export ANDROID_PRODUCT_OUT=/home/developer/aosp/out/target/product/vsoc_x86_64
export ANDROID_HOST_OUT=/home/developer/aosp/out/host/linux-x86
export PATH=$ANDROID_HOST_OUT/bin:$PATH

echo "=========================================="
echo "  LOXY OS - RESMI CUTTLEFISH WEBRTC"
echo "=========================================="

# Check if already running
if ps aux | grep -v grep | grep -q "webrtc_operator"; then
    echo "[OK] Cuttlefish WebRTC zaten calisiyor!"
    exit 0
fi

echo "[1/3] Onceki oturumlar temizleniyor..."
stop_cvd 2>/dev/null || true
pkill -9 -f crosvm 2>/dev/null || true
pkill -9 -f webRTC 2>/dev/null || true
pkill -9 -f webrtc_operator 2>/dev/null || true
sleep 1

echo "[2/3] Loxy OS Cuttlefish ayaga kaldiriliyor (WebRTC + KVM)..."
launch_cvd \
  --daemon=true \
  --start_webrtc=true \
  --gpu_mode=guest_swiftshader \
  --enable_tap_devices=false \
  --vhost_user_vsock=true \
  --enable_wifi=false \
  --netsim=false \
  --netsim_bt=false \
  --netsim_uwb=false \
  --kernel_path=/home/developer/aosp/out/target/product/vsoc_x86_64/kernel \
  --report_anonymous_usage_stats=n \
  --x_res=720 \
  --y_res=1600 \
  --dpi=320

echo "[3/3] LOXY OS SANAL MAKINESI CALISIYOR!"
echo "      Erisim adresi: https://localhost:8443/"
if [ -t 1 ]; then
    tail -f /home/developer/cuttlefish/instances/cvd-1/logs/launcher.log
else
    tail -n 30 /home/developer/cuttlefish/instances/cvd-1/logs/launcher.log 2>/dev/null || true
fi
