SELECT ROUND(s.ts/1e9,3) AS t, ROUND(s.dur/1e6,1) AS ms, s.name
FROM slice s JOIN thread_track tt ON s.track_id = tt.id JOIN thread t USING(utid) JOIN process p USING(upid)
WHERE p.name = 'com.android.systemui' AND t.tid = p.pid AND s.name LIKE 'Choreographer#doFrame%' AND s.dur > 16e6
ORDER BY s.dur DESC LIMIT 12;
