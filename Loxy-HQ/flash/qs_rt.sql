with df as (
  select s.id, s.ts, s.dur from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process p using(upid)
  where p.name = 'com.android.systemui' and t.name = 'RenderThread' and s.name like 'DrawFrame%'
)
select df.ts as fts, df.dur as fdur, c.name, c.depth, sum(c.dur) as cdur, count(*) as n
from df join descendant_slice(df.id) c
group by df.id, c.name, c.depth
order by df.ts, cdur desc;
