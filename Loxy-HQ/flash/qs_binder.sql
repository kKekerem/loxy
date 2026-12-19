INCLUDE PERFETTO MODULE android.binder;
select client_ts, client_dur, aidl_name, binder_txn_id, client_process, client_thread, server_process, server_thread, server_ts, server_dur, is_main_thread
from android_binder_txns where client_process = 'com.android.systemui' and client_dur > 8e6 order by client_ts;
