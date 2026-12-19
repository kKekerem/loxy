select count(*) as n, cast(avg(s.dur) / 1000 as int) as avg_us, cast(max(s.dur) / 1000 as int) as max_us from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process p using(upid)
where p.name = 'com.android.systemui' and t.name = 'RenderThread' and s.name = 'DrawFrames';
