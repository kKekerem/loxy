SELECT s.name, s.depth, COUNT(*) n, CAST(SUM(s.dur)/1e6 AS INT) total_ms, CAST(AVG(s.dur)/1e4 AS INT)/100.0 avg_ms, CAST(MAX(s.dur)/1e6 AS INT) max_ms
FROM slice s JOIN thread_track tt ON s.track_id = tt.id JOIN thread t USING(utid)
WHERE t.name = 'RenderEngine' AND s.depth >= 2
GROUP BY s.name, s.depth ORDER BY total_ms DESC LIMIT 15;
