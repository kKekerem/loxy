cd ~/aosp/out
date +%H:%M:%S
ls -la --time-style=+%d.%m_%H:%M:%S .siso_fs_state .siso_fs_state.journal .siso_deps 2>&1
echo "--- newest siso logs"
ls -t siso*.INFO* siso.*.log.INFO.* 2>/dev/null | head -3
f=$(ls -t siso.*.log.INFO.* 2>/dev/null | head -1)
echo "--- $f ($(wc -l < $f) lines)"
grep -iE "fs_state|journal|load|restor|state" $f | head -15 | cut -c1-220
echo "--- tail"
tail -5 $f | cut -c1-220
echo "--- siso process"
ps -eo pid,etime,pcpu,rss,stat,args --sort=-pcpu | grep -E "[s]iso" | head -3 | cut -c1-150
