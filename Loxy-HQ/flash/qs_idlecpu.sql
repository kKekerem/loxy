select p.name as proc, sum(s.dur) as ns, count(*) as n from sched s join thread t using(utid) join process p using(upid)
where s.ts >= (select ts from slice where name = 'LOXYMARK idle' limit 1)
  and s.ts < (select ts from slice where name = 'LOXYMARK idle' limit 1) + 3000000000
  and s.utid != 0
group by p.name order by ns desc limit 12;
