select s.ts, s.dur, s.depth, s.name, (select p.name from slice p where p.id = s.parent_id) as parent,
  (select g.name from slice g where g.id = (select p.parent_id from slice p where p.id = s.parent_id)) as grandparent
from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process pr using(upid)
where pr.name = 'com.android.systemui' and t.name = 'RenderThread' and s.name like 'alpha caused saveLayer 1080x2340%' order by s.ts limit 12;
