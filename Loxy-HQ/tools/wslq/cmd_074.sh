# wait (max ~28 min per queue slot) for the targeted build to finish
for i in $(seq 1 330); do grep -q "bitti rc=" ~/begonia_target_build.log && break; sleep 5; done
date +%T; grep -a "bitti rc=" ~/begonia_target_build.log | tail -1
tail -c 1500 ~/begonia_target_build.log | tr '\r' '\n' | grep -vE "^find:|warning:" | tail -4 | cut -c1-200
