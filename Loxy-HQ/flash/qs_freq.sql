select c.ts - 111259792928 as rel, cast(c.value as int) as khz, t.cpu from counter c join cpu_counter_track t on c.track_id = t.id
where t.name = 'cpufreq' and c.ts >= 111259792928 - 2000000000 and c.ts < 111259792928 + 600000000 order by c.ts;
