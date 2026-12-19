WITH d AS (
  SELECT s.id, s.ts, s.dur, s.track_id, s.depth FROM slice s
  JOIN thread_track tt ON s.track_id = tt.id JOIN thread t USING(utid) JOIN process p USING(upid)
  WHERE p.name = 'com.android.systemui' AND t.tid = p.pid
    AND (s.name = 'draw-VRI[NotificationShade]' OR s.name = 'traversal'))
SELECT c.name, c.depth - d.depth AS rel, COUNT(*) AS n, ROUND(SUM(c.dur)/1e6,1) AS total_ms, ROUND(MAX(c.dur)/1e6,1) AS max_ms
FROM slice c JOIN d ON c.track_id = d.track_id AND c.ts >= d.ts AND c.ts < d.ts + d.dur AND c.depth > d.depth
GROUP BY c.name, rel ORDER BY total_ms DESC LIMIT 25;
