tail -c 2500 ~/begonia_target_build.log | tr '\r' '\n' | grep -v "^find:" | tail -6 | cut -c1-200
pgrep -af "[l]oxy_build_target" | cut -c1-80
ls -la --time-style=+%H:%M ~/aosp/out/target/product/begonia/system/apex/com.android.tethering.capex
