select s.ts, s.name from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process p using(upid)
where p.name = 'com.android.systemui' and s.name like 'alpha caused saveLayer%' order by s.ts;
