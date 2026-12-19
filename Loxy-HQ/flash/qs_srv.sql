INCLUDE PERFETTO MODULE android.binder;
select s.ts - b.server_ts as rel, s.dur, s.depth, s.name from android_binder_txns b join thread_track tt on tt.utid = b.server_utid join slice s on s.track_id = tt.id
where b.binder_txn_id = 87154 and s.ts >= b.server_ts and s.ts < b.server_ts + b.server_dur order by s.ts limit 60;
