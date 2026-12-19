cd ~/aosp
sed -n 2455893p out/build-loxy_begonia.ninja | grep -o "build_image[^)]*" | head -3 | cut -c1-700
sed -n 2455893p out/build-loxy_begonia.ninja | grep -o "PATH=[^ ]*" | head -2 | cut -c1-300
