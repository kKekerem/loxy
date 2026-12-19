git -C ~/aosp/system/bpf branch -f loxy-legacy-kernel c8ccbc8 && echo "branch loxy-legacy-kernel -> c8ccbc8"
for i in $(seq 1 340); do grep -q "bitti rc=" ~/begonia_target_build.log && break; sleep 5; done
date +%T; grep -a "bitti rc=" ~/begonia_target_build.log | tail -1
tail -c 1500 ~/begonia_target_build.log | tr '\r' '\n' | grep -vE "^find:|warning:" | tail -4 | cut -c1-200
