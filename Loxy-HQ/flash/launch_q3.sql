SELECT p.name AS proc, a.jank_type, COUNT(*) AS n, ROUND(AVG(a.dur)/1e6,1) AS avg_ms
FROM actual_frame_timeline_slice a JOIN process p USING (upid)
WHERE p.name IN ('com.android.launcher3','com.android.systemui')
GROUP BY p.name, a.jank_type ORDER BY n DESC LIMIT 16;
