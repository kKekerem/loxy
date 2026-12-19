select s.ts, s.dur from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process p using(upid)
where p.name = 'com.android.systemui:wallpaper' and s.name like 'Drawing %' order by s.ts;
