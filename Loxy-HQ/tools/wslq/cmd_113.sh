# arm64 Pixel apps for begonia (rate limited: the USB disk drops under heavy writes)
set -e
S=~/loxy_work/gapps_arm64/prod
D=~/aosp/vendor/loxy/prebuilt/google/arm64
mkdir -p $D
cp() { ionice -c3 nice -n 19 rsync --bwlimit=15000 "$1" "$D/$2"; }
cp $S/priv-app/GoogleDialer/GoogleDialer.apk GoogleDialer.apk
cp $S/app/GoogleContacts/GoogleContacts.apk GoogleContacts.apk
cp $S/priv-app/PrebuiltBugle/PrebuiltBugle.apk GoogleMessages.apk
cp $S/app/CalendarGooglePrebuilt/CalendarGooglePrebuilt.apk GoogleCalendar.apk
cp $S/app/Photos/Photos.apk GooglePhotos.apk
cp $(ls $S/priv-app/PrebuiltDeskClockGoogle_76060331/*.apk | head -1) GoogleClock.apk
cp $S/app/YouTube/YouTube.apk YouTube.apk
ls -la $D
sha1sum $D/*.apk
