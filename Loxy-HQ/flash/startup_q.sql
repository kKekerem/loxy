INCLUDE PERFETTO MODULE android.startup.startups;
SELECT package, startup_type, ROUND(dur / 1e6, 0) AS dur_ms
FROM android_startups
ORDER BY ts;
