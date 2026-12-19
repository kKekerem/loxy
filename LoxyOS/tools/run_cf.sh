#!/bin/bash
set -e
export ANDROID_PRODUCT_OUT=/home/developer/aosp/out/target/product/vsoc_x86_64
export ANDROID_HOST_OUT=/home/developer/aosp/out/host/linux-x86
export PATH=$ANDROID_HOST_OUT/bin:$PATH

echo "Cleaning previous instances..."
stop_cvd 2>/dev/null || true
pkill -9 -f crosvm 2>/dev/null || true
sleep 1

echo "Launching Cuttlefish with KVM..."
launch_cvd \
  --daemon=true \
  --start_webrtc=true \
  --gpu_mode=guest_swiftshader \
  --enable_tap_devices=false \
  --report_anonymous_usage_stats=n \
  --x_res=720 \
  --y_res=1600 \
  --dpi=320

echo "CVD launch completed with code $?"
