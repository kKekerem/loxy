SELECT t.name th, s.name, COUNT(*) n, CAST(SUM(s.dur)/1e6 AS INT) total_ms, CAST(AVG(s.dur)/1e5 AS INT)/10.0 avg_ms, CAST(MAX(s.dur)/1e6 AS INT) max_ms
FROM slice s JOIN thread_track tt ON s.track_id = tt.id JOIN thread t USING(utid) JOIN process p USING(upid)
WHERE p.name LIKE '%surfaceflinger%' AND s.depth <= 2
GROUP BY th, s.name ORDER BY total_ms DESC LIMIT 25;
