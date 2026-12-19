select s.ts, s.dur, s.cpu, t.tid, t.name from sched s join thread t using(utid)
where t.upid = (select upid from process where name like '%surfaceflinger%') and (t.tid = (select pid from process where name like '%surfaceflinger%') or t.name like 'RenderEngine%')
order by s.ts;
