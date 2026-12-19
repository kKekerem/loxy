select s.ts - 111259792928 as rel, s.dur, s.cpu, t.tid, t.name from sched s join thread t using(utid)
where t.tid in (select tid from thread where upid = (select upid from process where name = 'com.android.systemui') and (tid = (select pid from process where name = 'com.android.systemui') or name = 'RenderThread'))
and s.ts >= 111259792928 + 40000000 and s.ts < 111259792928 + 600000000 order by s.ts;
