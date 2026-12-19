tail -6 ~/aosp/device/redmi/begonia/device.mk | cat -A | cut -c1-120
echo ---
ls -la ~/loxy_build_target_begonia.sh ~/begonia_target_build.log 2>&1
tail -5 ~/begonia_target_build.log 2>/dev/null
pgrep -af "soong_ui|loxy_build_target" | cut -c1-150
