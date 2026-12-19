date +%T
tail -c 2500 ~/begonia_target_build.log | tr '\r' '\n' | grep -vE "^find:|warning:" | tail -5 | cut -c1-200
pgrep -af "[l]oxy_build_target" | cut -c1-80
