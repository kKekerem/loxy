select ts, dur/1000000 as ms, name from slice where name like 'launching:%' or name like 'MetricsLogger:launchObserver%' order by ts;
