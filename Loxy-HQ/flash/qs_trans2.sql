select name from sqlite_master where type in ('table','view') and (name like '%transition%' or name like '%winscope%') limit 40;
