#!/bin/bash
# Extracts CSVs from a reference-device trace (14 Nov, Galaxy Tab S9): shell transitions, SF
# frames, app frames, launcher / SystemUI main threads, input. Usage: tab_extract.sh <run dir>
R=$1; L=${2:-com.sec.android.app.launcher}
cd /mnt/d/Loxy-HQ/flash/$R || exit 1
TP=/home/developer/bin/trace_processor_shell
sed "s/com.android.launcher3/$L/" ../qs_lmain.sql > qs_lmain_here.sql
for q in ../qs_shelltr_cols ../qs_shelltr ../q3 ../qs_appframes2 ../qs_main qs_lmain_here ../qs_input ../qs_cuj; do
  n=$(basename $q); nice -n 10 $TP -q $q.sql probe.pftrace 2>/dev/null | grep -v '^\[' > $n.csv
  echo "$n $(wc -l < $n.csv)"
done
