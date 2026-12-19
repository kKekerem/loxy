#!/bin/bash
set -e
ulimit -n 65536 2>/dev/null || true

export ANDROID_PRODUCT_OUT=/home/developer/aosp/out/target/product/vsoc_x86_64
export ANDROID_HOST_OUT=/home/developer/aosp/out/host/linux-x86
export PATH=$ANDROID_HOST_OUT/bin:$PATH

echo "Stopping previous CVD..."
stop_cvd 2>/dev/null || true
pkill -9 -f crosvm 2>/dev/null || true
pkill -9 -f webRTC 2>/dev/null || true
pkill -9 -f webrtc_operator 2>/dev/null || true
sleep 1

echo "Launching Cuttlefish with direct kernel boot..."
launch_cvd \
  --daemon=true \
  --start_webrtc=true \
  --gpu_mode=guest_swiftshader \
  --enable_tap_devices=false \
  --vhost_user_vsock=true \
  --enable_wifi=false \
  --kernel_path=/home/developer/aosp/out/target/product/vsoc_x86_64/kernel \
  --report_anonymous_usage_stats=n \
  --x_res=720 \
  --y_res=1600 \
  --dpi=320

echo "Launch completed with code $?"
sleep 3
ps aux | grep -E "crosvm|webrtc" | grep -v grep || true
