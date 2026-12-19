set -e
cd ~/aosp
python3 <(tr -d '\r' < /mnt/d/Loxy-HQ/tools/patch/connectivity_ringbuf_414.py) ~/aosp
C=packages/modules/Connectivity
git -C $C diff --stat
git -C $C commit -qam "ConnectivityService: skip BPF ringbuf consumers on kernels without ringbuf

BPF ringbuf maps need Linux 5.8+. On begonia's 4.14 kernel the local-net
and loopback ringbuf maps are never created and opening them aborts
system_server. Start those consumers only when the map exists.

Co-Authored-By: RuFlo <ruv@ruv.net>"
git -C $C log --oneline -1
(setsid nohup ~/loxy_build_target_begonia.sh com.android.tethering > ~/begonia_target_build.log 2>&1 &)
sleep 5; pgrep -af "[l]oxy_build_target" | cut -c1-80 | head -1
