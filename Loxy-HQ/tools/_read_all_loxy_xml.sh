#!/bin/bash
for f in /home/developer/aosp/packages/apps/Settings/res/xml/loxy_*.xml /home/developer/aosp/packages/apps/Settings/res/xml/top_level_settings*.xml; do
  echo "=== $f ==="
  cat "$f"
done