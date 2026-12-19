select a.ts, a.dur, a.layer_name, p.name as proc, a.jank_type, a.present_type from actual_frame_timeline_slice a join process p using(upid) where p.name not like '%surfaceflinger%' order by a.ts;
