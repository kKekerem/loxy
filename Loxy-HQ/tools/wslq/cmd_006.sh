cd ~/aosp
for d in vendor/loxy device/redmi/begonia vendor/redmi/begonia hardware/mediatek; do
    echo "$d files=$(find $d -type f -not -path '*/.git/*' | wc -l) dirs=$(find $d -type d -not -path '*/.git*' | wc -l)"
done
echo "top-level dirs: $(ls -d */ | wc -l)"
ls -d */ | tr '\n' ' '
