WITH b AS (SELECT MIN(ts) AS t0 FROM slice)
SELECT CAST((s.ts - b.t0) / 500e6 AS INT) AS half_s,
  SUM(p.name = 'com.android.launcher3' AND s.name LIKE 'Choreographer#doFrame%') AS launcher_frames,
  SUM(p.name = 'com.android.systemui' AND s.name LIKE 'Choreographer#doFrame%') AS sysui_frames,
  SUM(p.name = 'com.google.android.deskclock' AND s.name LIKE 'Choreographer#doFrame%') AS clock_frames
FROM slice s JOIN thread_track tt ON s.track_id = tt.id JOIN thread t USING (utid) JOIN process p USING (upid), b
WHERE t.tid = p.pid GROUP BY half_s ORDER BY half_s;
