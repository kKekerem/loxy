SELECT a.key, a.display_value
FROM surfaceflinger_layer l
JOIN args a ON a.arg_set_id = l.arg_set_id
WHERE l.arg_set_id IN (
    SELECT arg_set_id FROM args WHERE key = 'name' AND display_value GLOB '*NotificationShade*')
  AND (a.key GLOB '*blur*' OR a.key GLOB '*corner*' OR a.key GLOB 'bounds.*'
       OR a.key GLOB 'screen_bounds.*' OR a.key = 'name')
LIMIT 120;
