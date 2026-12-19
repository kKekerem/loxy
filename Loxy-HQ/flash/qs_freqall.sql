select c.ts, cast(c.value as int) as khz, t.cpu from counter c join cpu_counter_track t on c.track_id = t.id where t.name = 'cpufreq' order by c.ts;
