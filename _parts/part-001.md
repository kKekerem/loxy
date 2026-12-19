# Part 1 of 250
Files >95MB are split into .partNNN chunks. `*.gitbare` dirs are bare git repos (rename to `.git`).

- aosp/cts/apps/SecurePlaybackTestApp/piano-keys-wv-cenc/wv-cenc-avc-1080p-60fps.mp4 -> rebuild: cat 'wv-cenc-avc-1080p-60fps.mp4'.part* > 'wv-cenc-avc-1080p-60fps.mp4'
