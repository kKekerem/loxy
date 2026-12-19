-- per-thread slices for SystemUI frames during the shade test
CREATE PERFETTO TABLE sui AS
SELECT s.ts, s.dur, s.name, t.name AS th, s.depth
FROM slice s JOIN thread_track tt ON s.track_id = tt.id JOIN thread t USING(utid) JOIN process p USING(upid)
WHERE p.name = 'com.android.systemui';
SELECT 'doFrame' k, COUNT(*) n, CAST(AVG(dur)/1e6 AS INT) avg_ms,
  SUM(dur > 16.6e6) over16, SUM(dur > 33e6) over33, CAST(MAX(dur)/1e6 AS INT) max_ms
FROM sui WHERE name LIKE 'Choreographer#doFrame%' AND th = 'ndroid.systemui';
