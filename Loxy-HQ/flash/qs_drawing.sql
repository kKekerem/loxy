select p.name as proc, s.name, count(*) as n from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process p using(upid)
where s.name like 'Drawing %' group by p.name, s.name order by n desc limit 30;
