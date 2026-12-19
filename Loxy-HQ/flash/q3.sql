select a.ts, a.dur, a.jank_type, a.gpu_composition from actual_frame_timeline_slice a join process p using(upid) where p.name like '%surfaceflinger%' order by a.ts;
