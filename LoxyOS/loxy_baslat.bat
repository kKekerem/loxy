@echo off
setlocal enabledelayedexpansion
title Loxy OS (Android 17 Baklava) - Resmi Emulator

echo =======================================================================
echo          LOXY OS (Android 17 Baklava API 36) - RESMI EMULATOR
echo =======================================================================
echo.

set SDK_ROOT=C:\Users\kkeke\AppData\Local\Android\Sdk
set ANDROID_SDK_ROOT=%SDK_ROOT%
set ANDROID_HOME=%SDK_ROOT%
set PATH=%SDK_ROOT%\emulator;%SDK_ROOT%\platform-tools;%PATH%
set EMU="%SDK_ROOT%\emulator\emulator.exe"

if not exist %EMU% (
    echo [!] HATA: Emulator bulunamadi: %EMU%
    pause
    exit /b 1
)

:: Eski kilit dosyalari ve takili surecleri temizle
taskkill /F /IM qemu-system-x86_64.exe 2>nul
taskkill /F /IM emulator.exe 2>nul
del /f /q "C:\Users\Monster\.android\avd\Loxy_Phone_API_36.avd\*.lock" 2>nul
del /f /q "C:\Users\Monster\.android\avd\Pixel_9_API_36.avd\*.lock" 2>nul

echo Mevcut Sanal Cihazlar:
echo   [1] Loxy OS Phone (Android 17 Baklava API 36) -- [VARSAYILAN & TAVSIYE EDILEN]
echo   [2] Pixel 9 (Android 15 API 35)
echo.
choice /C 12 /T 3 /D 1 /M "Hangi cihaz baslatilsin? (3 sn icinde secilmezse [1] Loxy OS baslar)"
set SECIM=%ERRORLEVEL%

set TARGET_AVD=Loxy_Phone_API_36
if "!SECIM!"=="2" set TARGET_AVD=Pixel_9_API_35

echo.
echo =======================================================================
echo  Baslatiliyor: !TARGET_AVD!
echo  Mod: Yerel Win32 Telefon Penceresi + Telefon Kasasi + Yan Donanim Tuslari
echo  GPU: NVIDIA RTX 4070 (Host Direct3D / Vulkan Hizlandirmali)
echo  Sistem: Loxy OS (60 FPS Kristal Logo + Dinamik Dongu + 0.65s Powered by Android)
echo =======================================================================
echo.
echo Emulator penceresi aciliyor, lutfen bekleyin...
echo.

:: Arka planda Loxy OS otomatik esitleyicisini baslat
start "Loxy OS Sync" /min cmd /c "d:\LoxyOS\tools\loxy_sync.bat"

:: Emulatoru yerel pencerede donanim tuslariyla baslat
start "" %EMU% -avd !TARGET_AVD! -gpu host -skin E:\Kerem\Uygulama\skins\pixel_9

echo [OK] Baslatma komutu gonderildi!
echo.
echo Telefon penceresi acilacaktir:
echo   - Sagdaki donanim tuslariyla (Guc, Ses, Ana Ekran, Geri) kontrol edebilirsiniz.
echo   - Sistem dogrudan Loxy OS imajindan baslatilmaktadir.
echo.
pause
