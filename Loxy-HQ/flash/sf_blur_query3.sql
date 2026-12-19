SELECT key, display_value, COUNT(*) AS n
FROM args
WHERE key GLOB '*blur*'
GROUP BY key, display_value
ORDER BY key
LIMIT 100;
