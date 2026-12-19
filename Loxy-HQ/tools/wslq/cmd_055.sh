date +%T
cd ~/aosp/out
f=$(ls -t siso.*.log.INFO.* 2>/dev/null | head -1); tail -3 $f | cut -c1-160
tail -c 600 ~/begonia_target_build.log | tr '\r' '\n' | tail -3 | cut -c1-160
ls -la --time-style=+%H:%M:%S .ninja_log | cut -c1-120
ps -eo pid,etime,pcpu,rss,stat,args --sort=-pcpu | grep -E "[s]iso|[c]lang|[j]ava|[a]pexer|[l]d.lld" | head -6 | cut -c1-150
