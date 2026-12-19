select s.name, count(*) as n from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process p using(upid)
where p.name = 'com.android.systemui' and (s.name like '%saveLayer%' or s.name like 'drawLayer%')
group by s.name order by n desc limit 12;
