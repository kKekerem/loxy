SELECT p.name AS proc, COUNT(*) AS frames, ROUND(AVG(a.dur)/1e6,1) AS avg_ms, ROUND(MAX(a.dur)/1e6,1) AS max_ms,
       SUM(a.dur > 17e6) AS over17, SUM(a.dur > 33e6) AS over33, GROUP_CONCAT(DISTINCT a.jank_type) AS janks
FROM actual_frame_timeline_slice a JOIN process p USING (upid)
GROUP BY p.name ORDER BY frames DESC LIMIT 10;
