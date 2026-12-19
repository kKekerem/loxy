INCLUDE PERFETTO MODULE android.winscope.transitions;
SELECT t.transition_id, t.ts, t.dispatch_ts, t.duration, t.finish_ts, t.transition_type, t.handler
FROM window_manager_shell_transitions t
WHERE t.transition_id BETWEEN 415 AND 430 ORDER BY t.transition_id;
