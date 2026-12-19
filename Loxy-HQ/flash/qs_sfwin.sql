select s.ts - 111259792928 as rel, s.dur, s.depth, s.name, t.name from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process p using(upid)
where p.name like '%surfaceflinger%' and s.ts >= 111259792928 and s.ts < 111259792928 + 600000000 and s.dur >= 2000000 and s.depth <= 4 order by s.ts;
