SELECT p.name AS proc, s.depth, s.name, COUNT(*) AS n, ROUND(SUM(s.dur)/1e6,1) AS total_ms, ROUND(AVG(s.dur)/1e6,2) AS avg_ms
FROM slice s JOIN thread_track tt ON s.track_id = tt.id JOIN thread t USING (utid) JOIN process p USING (upid)
WHERE p.name IN ('com.android.launcher3','com.android.systemui') AND t.tid = p.pid AND s.depth BETWEEN 2 AND 6
GROUP BY p.name, s.depth, s.name ORDER BY n DESC LIMIT 40;
