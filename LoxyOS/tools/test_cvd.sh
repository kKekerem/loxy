#!/bin/bash
export ANDROID_PRODUCT_OUT=/home/developer/aosp/out/target/product/vsoc_x86_64
export ANDROID_HOST_OUT=/home/developer/aosp/out/host/linux-x86
export PATH=$ANDROID_HOST_OUT/bin:$PATH

$ANDROID_HOST_OUT/bin/assemble_cvd --help 2>&1 | grep -E "vsock|wifi|openwrt" | head -n 40
