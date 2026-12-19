#!/bin/bash
# Builds only Launcher3QuickStep (item 122: a stale swipe handler no longer cancels the next launch) for adb
# install, at idle I/O priority.
cd /home/developer/aosp || exit 1
if pgrep -x soong_ui >/dev/null; then echo "another build is running" >&2; exit 1; fi
ionice -c3 -p $$; renice -n 19 -p $$ >/dev/null
source build/envsetup.sh >/dev/null
lunch loxy_begonia-trunk_staging-userdebug >/dev/null || exit 1
export USE_CCACHE=1 CCACHE_DIR=/home/developer/aosp/out/.ccache CCACHE_EXEC=$(which ccache)
export GOMEMLIMIT=12GiB GOGC=60 GOMAXPROCS=6
echo "=== launcher 122 build $(date +%T)"
m -k -j6 Launcher3QuickStep
rc=$?
echo "=== launcher bitti rc=$rc $(date +%T)"
exit $rc
