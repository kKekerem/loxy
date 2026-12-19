date +%H:%M:%S
tail -c 4000 ~/begonia_loxy_build.log | tr '\r' '\n' | grep -E '^\[ *[0-9]+%' | tail -6 | cut -c1-200
echo "--- running build children (oldest first)"
ps -eo pid,etime,pcpu,rss,args --sort=start_time | grep -vE 'plan9|bash|ps -eo|grep|sleep|tail|cut|siso --log|soong_ui|init|sshd|loxy_' | tail -15 | cut -c1-260
echo "--- system.img state"
ls -la --time-style=+%H:%M:%S ~/aosp/out/target/product/begonia/*.img 2>/dev/null
ls -la --time-style=+%H:%M:%S ~/aosp/out/target/product/begonia/obj/PACKAGING/system_intermediates/ 2>/dev/null | tail -5
