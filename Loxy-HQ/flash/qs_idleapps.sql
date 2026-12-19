select p.name as proc, count(*) as n from actual_frame_timeline_slice a join process p using(upid)
where a.ts >= 108210817544 and a.ts < 108210817544 + 3000000000 group by p.name order by n desc;
