@echo off
title Loxy OS - Resmi Android Studio Emulator
echo =======================================================================
echo          LOXY OS - RESMI ANDROID STUDIO QEMU EMULATORU
echo =======================================================================
echo.

set EMU=C:\Users\kkeke\AppData\Local\Android\Sdk\emulator\emulator.exe

if not exist "%EMU%" (
    echo [!] HATA: Android SDK Emulator bulunamadi: %EMU%
    pause
    exit /b 1
)

echo [OK] Android SDK QEMU Motoru Hazir (v35.3.11.0 gfxstream)
echo.
echo Mevcut Sanal Cihazlar (AVD):
echo   [1] Pixel 9 (Android 17 / Baklava API 36)  -- [VARSAYILAN & TAVSIYE EDILEN]
echo   [2] Pixel 7 Pro (Android 17 / Baklava API 36)
echo   [3] Pixel 9 (Android 15 API 35)
echo.
set /p SECIM="Hangi cihaz baslatilsin? (Varsayilan 1): "
if "%SECIM%"=="" set SECIM=1

set TARGET_AVD=Pixel_9_API_36
if "%SECIM%"=="2" set TARGET_AVD=Pixel_7_Pro_API_36
if "%SECIM%"=="3" set TARGET_AVD=Pixel_9_API_35

echo.
echo =======================================================================
echo   Baslatiliyor: %TARGET_AVD%
echo   Mod: Yerel Win32 Penceresi + Telefon Kasasi + Yan Donanim Tuslari
echo   GPU: Dogrudan Windows Donanim Hizlandirmasi (gfxstream)
echo =======================================================================
echo.

start "" "%EMU%" -avd %TARGET_AVD% -writable-system

echo [OK] Emulator penceresi acildi!
echo Telefon acildiginda sagdaki donanim tuslariyla (Guc, Ses, Geri, Ana Ekran)
echo tam olarak gercek bir telefon gibi kontrol edebilirsiniz.
echo.
pause
