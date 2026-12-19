date +%H:%M:%S
L=$(grep -oE '[~/a-zA-Z0-9_.]+\.log' ~/loxy_status.sh | head -1)
L=${L/#\~/$HOME}
echo "--- log $L"
tail -c 6000 "$L" | tr '\r' '\n' | grep -E '^\[ *[0-9]+%' | tail -12 | cut -c1-230
echo "--- top processes"
ps -eo pid,etime,pcpu,rss,args --sort=-pcpu | head -14 | cut -c1-230
