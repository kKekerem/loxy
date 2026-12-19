select s.ts, s.dur, s.name, t.name as thread, p.name as proc from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process p using(upid)
where s.name like 'deliverInputEvent%' or s.name like 'dispatchMotionLocked%' or s.name like 'InputDispatcher%' order by s.ts;
