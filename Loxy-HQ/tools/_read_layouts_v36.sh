#!/bin/bash
for f in /home/developer/aosp/packages/apps/Settings/res/layout-v36/*.xml /home/developer/aosp/packages/apps/Settings/res/layout/loxy_*.xml; do
  echo "=== $f ==="
  cat "$f"
done