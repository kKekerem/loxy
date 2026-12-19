select a.ts, a.dur, a.jank_type, a.layer_name from actual_frame_timeline_slice a join process p using(upid) where p.name = 'com.android.systemui' order by a.ts;
