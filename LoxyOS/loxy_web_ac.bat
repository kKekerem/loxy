@echo off
setlocal
title Loxy OS — Resmi Cuttlefish WebRTC Sanal Makinesi

echo =======================================================================
echo          LOXY OS (Android 17 Baklava API 36) - GERCEK SANAL MAKINE
echo =======================================================================
echo.
echo [1/2] WSL aosp-dev uzerinde gercek Cuttlefish VM kontrol ediliyor...
wsl.exe -d aosp-dev -u developer -- /bin/bash /mnt/d/LoxyOS/start_cuttlefish.sh

echo.
echo [2/2] Tarayici aciliyor: https://localhost:8443/
start https://localhost:8443/

echo.
echo =======================================================================
echo [ONEMLI NOT - TARAYICI UYARISI HAKKINDA]:
echo   Tarayicinizda "Baglantiniz gizli degil" uyarisi cikarsa:
echo   1. "Gelismis" (Advanced) butonuna tiklayin.
echo   2. "localhost sitesine ilerle (guvenli degil)" secenegine tiklayin.
echo   3. Acilan ekranda "cvd-1" cihazina tiklayarak gercek telefonu yonetin!
echo =======================================================================
echo.
pause
