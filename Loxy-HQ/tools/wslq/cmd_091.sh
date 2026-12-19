cd ~/aosp
ls out/host/linux-x86/bin/host_init_verifier
out/host/linux-x86/bin/host_init_verifier --help 2>&1 | head -12
out/host/linux-x86/bin/host_init_verifier ~/loxy_work/sysfix/netbpfload_d.rc 2>&1 | tail -15
