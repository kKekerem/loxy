for i in $(seq 1 340); do grep -q "bitti rc=" ~/begonia_target_build.log && break; sleep 5; done
tail -c 3000 ~/begonia_target_build.log | tr '\r' '\n' | grep -vE "^find:|warning:" | tail -12 | cut -c1-220
ls -la --time-style=+%H:%M ~/aosp/out/target/product/begonia/system/apex/com.android.tethering.capex
