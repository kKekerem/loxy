for i in $(seq 1 340); do grep -q "bitti rc=" ~/begonia_target_build.log && break; sleep 5; done
date +%T; grep -a "bitti rc=" ~/begonia_target_build.log | tail -1
