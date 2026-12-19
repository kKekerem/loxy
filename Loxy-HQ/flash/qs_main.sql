select s.ts, s.dur, s.name, s.depth, t.name as thread from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process p using(upid)
where p.name = 'com.android.systemui' and t.name != 'RenderThread' order by s.ts;
