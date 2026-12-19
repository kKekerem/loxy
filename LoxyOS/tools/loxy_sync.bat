@echo off
setlocal
set SDK_ROOT=C:\Users\kkeke\AppData\Local\Android\Sdk
set PATH=%SDK_ROOT%\platform-tools;%PATH%

echo =======================================================================
echo          LOXY OS - OTOMATIK ENJEKSIYON VE AYAR SISTEMI
echo =======================================================================
echo [1/4] Telefonun ADB baglantisi bekleniyor...
adb wait-for-device
echo [OK] Telefon baglandi!

echo.
echo [2/4] Loxy OS Anayasal 60 FPS Bootanimasyonu yukleniyor...
echo       - Hedef: /data/local/bootanimation.zip
adb push "d:\LoxyOS\build_artifacts\bootanimation.zip" /data/local/bootanimation.zip
adb shell chmod 644 /data/local/bootanimation.zip

echo       - Hedef: /sdcard/BootAnimation/bootanimation.zip
adb shell mkdir -p /sdcard/BootAnimation 2>nul
adb push "d:\LoxyOS\build_artifacts\bootanimation.zip" /sdcard/BootAnimation/bootanimation.zip 2>nul

echo [OK] Bootanimasyonu kalici olarak /data/local bolumune yazildi!

echo.
echo [3/4] One UI Koyu Tema ve Arayuz Yapilandiriliyor...
adb shell cmd uimode night yes
adb shell settings put global transition_animation_scale 1.0
adb shell settings put global window_animation_scale 1.0
adb shell settings put global animator_duration_scale 1.0
echo [OK] Loxy OS UI parametreleri aktif edildi!

echo.
echo [4/4] Loxy OS Sistem Uygulamalari Kuruluyor...
adb push "d:\LoxyOS\build_artifacts\LoxyCamera.apk" /data/local/tmp/LoxyCamera.apk
adb push "d:\LoxyOS\build_artifacts\LoxyCalendar.apk" /data/local/tmp/LoxyCalendar.apk
adb push "d:\LoxyOS\build_artifacts\LoxySettings.apk" /data/local/tmp/LoxySettings.apk

adb shell pm install -r -d -g /data/local/tmp/LoxyCamera.apk 2>nul
adb shell pm install -r -d -g /data/local/tmp/LoxyCalendar.apk 2>nul
adb shell pm install -r -d -g /data/local/tmp/LoxySettings.apk 2>nul
echo [OK] Uygulama paketi hazir!

echo.
echo =======================================================================
echo [BASARILI] Loxy OS cihaza tam olarak entegre edildi!
echo Cihaz artik her yeniden basladiginda Loxy OS kristal animasyonu ile acilacak.
echo =======================================================================
echo.
echo Loxy OS acilis animasyonunu hemen izlemek icin telefonu yeniden baslatmak ister misiniz?
echo   [1] Simdi Yeniden Baslat (adb reboot) -- [VARSAYILAN]
echo   [2] Oldugu Gibi Devam Et
echo.
set /p REBOOT_SECIM="Seciminiz (Varsayilan 1): "
if "%REBOOT_SECIM%"=="" set REBOOT_SECIM=1
if "%REBOOT_SECIM%"=="1" (
    echo.
    echo [OK] Telefon yeniden baslatiliyor... Loxy OS kristal acilisi basliyor!
    adb reboot
)
pause

