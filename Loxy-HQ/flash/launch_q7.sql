SELECT p.name AS proc, a.layer_name, COUNT(*) AS n, ROUND(AVG(a.dur)/1e6,1) AS avg_ms
FROM actual_frame_timeline_slice a JOIN process p USING (upid)
WHERE p.name IN ('com.android.launcher3','com.android.systemui','com.android.systemui:wallpaper')
GROUP BY p.name, a.layer_name ORDER BY n DESC LIMIT 12;
