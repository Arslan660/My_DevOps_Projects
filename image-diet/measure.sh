#!/usr/bin/env bash
# Har app ke andar Dockerfile.<naam> files build karke size table print karta hai.
set -euo pipefail
cd "$(dirname "$0")"
printf "%-32s %s\n" "IMAGE" "SIZE"
for app in python-app node-app go-app; do
  for df in "$app"/Dockerfile.*; do
    [ -e "$df" ] || continue
    tag="diet-${app}:${df##*.}"
    docker build -q -f "$df" -t "$tag" "$app" >/dev/null
    printf "%-32s %s\n" "$tag" "$(docker image inspect -f '{{.Size}}' "$tag" | awk '{printf "%.1f MB", $1/1024/1024}')"
  done
done
