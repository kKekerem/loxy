select s.ts, s.dur, s.name, t.name as th from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process p using(upid)
where p.name like '%surfaceflinger%' and (s.name like 'drawLayersInternal%' or s.name like 'composite %' or s.name = 'flush surface' or s.name like 'waiting for RE Completion%') order by s.ts;
