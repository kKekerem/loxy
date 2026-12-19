SELECT p.name AS proc, t.name AS thread, s.name, COUNT(*) AS n, ROUND(SUM(s.dur)/1e6,1) AS total_ms,
       ROUND(AVG(s.dur)/1e6,2) AS avg_ms, ROUND(MAX(s.dur)/1e6,1) AS max_ms
FROM slice s JOIN thread_track tt ON s.track_id = tt.id JOIN thread t USING (utid) JOIN process p USING (upid)
WHERE p.name IN ('com.android.launcher3','com.android.systemui') AND s.depth <= 1
  AND (t.tid = p.pid OR t.name = 'RenderThread')
GROUP BY p.name, t.name, s.name ORDER BY total_ms DESC LIMIT 30;
