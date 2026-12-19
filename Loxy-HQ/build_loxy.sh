#!/bin/bash
set -e

echo "=== LOXY OS BUILD SYSTEM ==="
cd /home/developer/aosp

# High-Performance Go Runtime Configuration (24GB Physical RAM allocated)
export GOMEMLIMIT=20GiB
export GOGC=50
export GOMAXPROCS=20

echo "[1/3] Setting up build environment..."
source build/envsetup.sh

echo "[2/3] Configuring product target (aosp_cf_x86_64_phone trunk_staging userdebug)..."
lunch aosp_cf_x86_64_phone trunk_staging userdebug

echo "[3/3] Starting full parallel compilation with $(nproc) cores..."
m -j$(nproc)

echo "=== LOXY OS BUILD COMPLETED SUCCESSFULLY ==="
