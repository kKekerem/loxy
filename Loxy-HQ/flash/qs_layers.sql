select s.name, count(*) as n, sum(s.dur) as total from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process p using(upid)
where p.name = 'com.android.systemui' and t.name = 'RenderThread' and (s.name like 'drawLayer%' or s.name like '%Layer%' or s.name like 'shader%' or s.name like 'RenderEffect%' or s.name like '%saveLayer%')
group by s.name order by total desc limit 30;
