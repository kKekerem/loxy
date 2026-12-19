select s.ts, s.dur, s.cpu, t.tid, t.name from sched s join thread t using(utid)
where t.upid = (select upid from process where name = 'com.android.systemui') and (t.tid = (select pid from process where name = 'com.android.systemui') or t.name = 'RenderThread')
order by s.ts;
