set -e
cd ~/aosp
C=packages/modules/Connectivity
sed -i 's/        fillLegacyArrayMap(fd, md\[i\]);/        fillLegacyArrayMap(fd.get(), md[i]);/' $C/bpf/loader/NetBpfLoad.cpp
grep -n "fillLegacyArrayMap(" $C/bpf/loader/NetBpfLoad.cpp
grep -n "static int pinMap(\|bool mapMatchesExpectations(" $C/bpf/loader/NetBpfLoad.cpp
git -C $C commit -qam "bpf: pass the raw fd when filling legacy array maps

Co-Authored-By: RuFlo <ruv@ruv.net>"
git -C $C log --oneline -1
pgrep -af "[s]oong_ui|[s]iso" | cut -c1-60 || true
(setsid nohup ~/loxy_build_target_begonia.sh com.android.tethering > ~/begonia_target_build.log 2>&1 &)
sleep 5; pgrep -af "[l]oxy_build_target" | cut -c1-80
