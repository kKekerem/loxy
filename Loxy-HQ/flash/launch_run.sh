TP=~/aosp/prebuilts/tools/linux-x86_64/perfetto/trace_processor_shell
cp /mnt/d/Loxy-HQ/flash/shots_1111/launch17.pftrace /tmp/launch17.pftrace
for q in launch_q1 launch_q2; do echo "=== $q"; ionice -c3 nice -n 10 $TP -q /mnt/d/Loxy-HQ/flash/$q.sql /tmp/launch17.pftrace 2>/dev/null; done
