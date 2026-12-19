SELECT DISTINCT a.key, a.display_value
FROM args a
WHERE a.arg_set_id IN (
    SELECT arg_set_id FROM args WHERE key = 'background_blur_radius' AND int_value > 0)
  AND (a.key GLOB 'blur_regions*' OR a.key = 'name' OR a.key = 'background_blur_radius')
ORDER BY a.key
LIMIT 200;
