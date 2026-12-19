select s.ts, s.dur, s.name from slice s join process_track pt on s.track_id = pt.id join process p using(upid)
where p.name = 'com.android.systemui' order by s.ts;
