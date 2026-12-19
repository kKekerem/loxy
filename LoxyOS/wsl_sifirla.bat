@echo off
title Loxy OS - WSL Sifirlama
echo ========================================================
echo   Loxy OS - WSL Kilidini Cozme Araci
echo ========================================================
echo.

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] Bu aracin calisabilmesi icin YONETICI yetkisi gerekiyor.
    echo.
    echo Lutfen bu dosyaya SAG TIKLAYIN ve "Yonetici olarak calistir" secin!
    echo.
    pause
    exit /b 1
)

echo [1/3] Donmus tum WSL surecleri zorla sonlandiriliyor...
taskkill /F /IM wsl.exe /T >nul 2>&1
taskkill /F /IM wslhost.exe /T >nul 2>&1
taskkill /F /IM wslrelay.exe /T >nul 2>&1
taskkill /F /IM wslservice.exe /T >nul 2>&1
timeout /t 2 /nobreak >nul

echo [2/3] WSL Servisi temiz olarak baslatiliyor...
net start WSLService

echo [3/3] WSL yanit verme testi yapiliyor...
timeout /t 2 /nobreak >nul
wsl.exe -d aosp-dev -u developer -e echo "WSL_BASARIYLA_CALISIYOR"

echo.
echo ========================================================
echo [OK] Islem tamamlandi! Yukarida "WSL_BASARIYLA_CALISIYOR"
echo      yaziyorsa artik "loxy_baslat.bat" calisacaktir.
echo ========================================================
echo.
pause
