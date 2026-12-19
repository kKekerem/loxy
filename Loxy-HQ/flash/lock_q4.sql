SELECT t.name AS thread, s.name, COUNT(*) AS n, ROUND(SUM(s.dur)/1e6,1) AS total_ms, ROUND(MAX(s.dur)/1e6,1) AS max_ms
FROM slice s JOIN thread_track tt ON s.track_id = tt.id JOIN thread t USING(utid) JOIN process p USING(upid)
WHERE p.name = 'com.android.systemui' AND t.name IN ('RenderThread','hwuiTask0','hwuiTask1') AND s.dur > 1e6
GROUP BY t.name, s.name ORDER BY total_ms DESC LIMIT 25;
