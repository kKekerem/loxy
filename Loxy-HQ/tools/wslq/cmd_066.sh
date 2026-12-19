cd ~/aosp
ls prebuilts/clang/host/linux-x86/ | grep clang-r | tail -2
ls out/soong/ndk/sysroot/usr/lib/aarch64-linux-android/ 2>/dev/null | head -5
find out/soong/ndk -maxdepth 4 -name "libc.a" 2>/dev/null | head -3
ls prebuilts/ndk 2>/dev/null | head
