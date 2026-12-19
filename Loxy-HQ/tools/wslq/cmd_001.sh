date +%H:%M:%S
free -g | sed -n 2,3p
tr '\r' '\n' < ~/begonia_loxy_build.log | grep -v '^$' | tail -3 | cut -c1-160
