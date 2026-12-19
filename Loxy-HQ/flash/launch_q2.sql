SELECT t.name AS thread, s.depth, s.name, COUNT(*) AS n, ROUND(SUM(s.dur)/1e6,1) AS total_ms,
       ROUND(AVG(s.dur)/1e6,2) AS avg_ms, ROUND(MAX(s.dur)/1e6,1) AS max_ms
FROM slice s JOIN thread_track tt ON s.track_id = tt.id JOIN thread t USING (utid) JOIN process p USING (upid)
WHERE p.name GLOB '*surfaceflinger*' AND s.depth <= 2
GROUP BY t.name, s.depth, s.name ORDER BY total_ms DESC LIMIT 30;
