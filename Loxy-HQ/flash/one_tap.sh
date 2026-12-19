#!/system/bin/sh
# One trial: open A, swipe home, tap $5 (A or B) 0.25 s later. Writes marks.
AX=$1; AY=$2; TX=$3; TY=$4
M=/data/local/tmp/lt_marks.txt
: > $M
mark() { echo "$(cut -d' ' -f1 /proc/uptime) $1" >> $M; }
f=$(dumpsys window | grep -m1 mCurrentFocus)
case "$f" in *launcher3/*) ;; *) mark "STOP $f"; exit 1;; esac
mark open; input tap $AX $AY; sleep 1.6
mark close; input swipe 540 2330 540 1500 120 & (sleep 0.25; mark tap; input tap $TX $TY); wait
sleep 1.6; mark close2; input swipe 540 2330 540 1500 120; sleep 1.6; mark end
