select s.ts, s.dur, s.name, t.name as thread, p.name as proc from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process p using(upid)
where (p.name like '%surfaceflinger%' and (s.name like 'drawLayersInternal%' or s.name = 'BackgroundBlur' or s.name like 'composite%' or s.name like 'onMessageInvalidate%' or s.name like 'commit%'))
   or (p.name = 'com.android.systemui' and (s.name like 'DrawFrame%' or s.name like 'Choreographer#doFrame%' or s.name like 'dequeueBuffer%' or s.name like 'waitForBuffer%' or s.name like 'queueBuffer%'))
order by s.ts;
