tail -c 1500 ~/begonia_target_build.log | tr '\r' '\n' | tail -6 | cut -c1-200
pgrep -af "[l]oxy_build_target" | cut -c1-80
