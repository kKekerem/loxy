select c.ts, c.value from counter c join counter_track ct on c.track_id = ct.id where ct.name like 'VSYNC-sf' or ct.name like 'HW_VSYNC%' order by c.ts limit 20;
