cd ~/aosp/packages/modules/Connectivity
git log --format="%h %ad %s" --date=short -S "UBSAN_BUG" -- bpf | head -5
h=$(git log --format=%h -S "UBSAN_BUG" -- bpf | tail -1); [ -n "$h" ] && git show --stat --format="%B" $h | head -40
echo "--- map write failed commit"
h2=$(git log --format=%h -S "map write failed" -- bpf/netd | tail -1); [ -n "$h2" ] && git show --format="%h %ad%n%B" --date=short --stat $h2 | head -30
echo "--- configuration map key 1 users"
grep -rn "CURRENT_STATS_MAP_CONFIGURATION_KEY" --include=*.java --include=*.cpp --include=*.h --include=*.kt . | grep -v test | head -12
grep -rn "CONFIGURATION_MAP_SIZE\|DEFINE_BPF_MAP.*configuration_map" bpf | head -5
