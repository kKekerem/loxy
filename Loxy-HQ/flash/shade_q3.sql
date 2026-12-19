-- per-thread slices for SystemUI frames during the shade test
CREATE PERFETTO TABLE sui AS
SELECT s.ts, s.dur, s.name, t.name AS th, s.depth
FROM slice s JOIN thread_track tt ON s.track_id = tt.id JOIN thread t USING(utid) JOIN process p USING(upid)
WHERE p.name = 'com.android.systemui';
-- render thread top slices
SELECT name, COUNT(*) n, CAST(SUM(dur)/1e6 AS INT) total_ms, CAST(MAX(dur)/1e6 AS INT) max_ms
FROM sui WHERE th = 'RenderThread' AND depth BETWEEN 1 AND 2
GROUP BY name ORDER BY total_ms DESC LIMIT 12;
