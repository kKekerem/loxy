INCLUDE PERFETTO MODULE android.binder;
select ts.state, sum(ts.dur)/1e6 as ms, count(*) as n, ts.blocked_function, ts.waker_utid from android_binder_txns b join thread_state ts on ts.utid = b.server_utid
where b.binder_txn_id = 87154 and ts.ts >= b.server_ts and ts.ts < b.server_ts + b.server_dur group by ts.state, ts.blocked_function order by ms desc;
