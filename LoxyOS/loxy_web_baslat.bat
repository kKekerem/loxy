@echo off
setlocal
title Loxy OS — Web Konsolu ve Sanal Telefon

echo =======================================================================
echo          LOXY OS (Android 17 Baklava API 36) - WEB KONSOLU
echo =======================================================================
echo.
echo [1/3] Onceki servisler kontrol ediliyor...
taskkill /F /IM node.exe 2>nul

echo.
echo [2/3] Loxy OS Web Sunucusu baslatiliyor (Port 3000)...
start "Loxy OS Web Server" /min node "d:\LoxyOS\web_console\server.js"

timeout /t 2 /nobreak >nul

echo.
echo [3/3] Tarayici aciliyor: http://localhost:3000/
start http://localhost:3000/

echo.
echo =======================================================================
echo [OK] Loxy OS Web Konsolu basariyla acildi!
echo      - Telefon ekrani ve yan donanim tuslari tarayicinizda calisiyor.
echo      - 60 FPS Loxy Kristal acilis animasyonu, 0.65s PBA ve uygulamalar aktif!
echo =======================================================================
echo.
pause
