@echo off
chcp 65001 >nul
title Loxy OS - tam derleme
echo Loxy OS tam sistem derlemesi: agacin en son hali (loxy_begonia).
echo Telefona hicbir sey yuklenmez. Derleme bu pencere kapansa da surer.
echo.
wsl -d aosp-dev -e bash /mnt/d/Loxy-HQ/tools/tam_derle.sh %*
echo.
pause
