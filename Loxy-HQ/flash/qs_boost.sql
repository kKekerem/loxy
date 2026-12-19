select s.ts, s.dur, s.name from slice s where s.name like '%oost%' or s.name like 'powerhal%' or s.name like '%PowerHal%' or s.name like 'perf_lock%' order by s.ts limit 200;
