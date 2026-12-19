select s.name, count(*) as n, pr.name as proc from slice s join thread_track tt on s.track_id = tt.id join thread t using(utid) join process pr using(upid)
where (s.name like '%eyguard%' or s.name like '%ransition%' or s.name like '%ouncer%' or s.name like '%nlock%' or s.name like '%oingAway%' or s.name like 'STL%' or s.name like '%cene%')
group by s.name, pr.name order by n desc limit 60;
