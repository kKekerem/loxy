select s.ts, s.dur, s.name from slice s where s.name like 'J<%' and s.dur > 0 order by s.ts;
