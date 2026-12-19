SELECT ROUND(AVG(value)/1e3,0) AS avg_mhz, ROUND(MIN(value)/1e3,0) AS min_mhz, ROUND(MAX(value)/1e3,0) AS max_mhz, COUNT(*) AS n, ct.name
FROM counter c JOIN counter_track ct ON c.track_id = ct.id
WHERE ct.name LIKE '%gpu%' OR ct.name LIKE '%GPU%' GROUP BY ct.name;
