date +%T
tail -c 4000 ~/begonia_target_build.log | tr '\r' '\n' | grep -vE "^find:|warning:" | tail -8 | cut -c1-200
echo "--- running"
ps -eo pid,etime,pcpu,rss,stat,args --sort=-pcpu | grep -vE "ps -eo|grep" | head -12 | cut -c1-200
echo "--- soong.log tail"
tail -15 ~/aosp/out/soong.log | cut -c1-220
free -m | head -3
