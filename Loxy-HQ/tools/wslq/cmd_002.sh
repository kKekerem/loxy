date +%H:%M:%S
free -g | sed -n 2,3p
cat /proc/loadavg
pgrep -af '[s]oong_build|[k]ati|[s]iso ninja' | cut -c1-70
tr '\r' '\n' < ~/begonia_loxy_build.log | grep -E 'analyzing Android.bp|rerunning soong|modified, regenerating|Globs changed' | tail -3
tr '\r' '\n' < ~/begonia_loxy_build.log | grep -oE '^\[ *[0-9]+% [0-9]+/[0-9]+' | tail -1
tr '\r' '\n' < ~/begonia_loxy_build.log | grep -v '^$' | tail -2 | cut -c1-150
