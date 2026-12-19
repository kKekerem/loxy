cd ~/aosp/out
f=$(ls -t siso.*.log.INFO.* 2>/dev/null | head -1); echo "$f"; ls -la --time-style=+%H:%M:%S $f
tail -12 $f | cut -c1-230
ls -la --time-style=+%H:%M:%S .siso_fs_state .siso_fs_state.journal 2>&1
