#!/usr/bin/env bash
set -u
base=${1-}
target=${2-}
if [[ ! $base =~ ^[0-9a-f]{40}$ || ! $target =~ ^[0-9a-f]{40}$ ]] ||
  [[ $(git rev-parse "$target^1" 2>/dev/null) != "$base" ]]; then
  echo deploy
  exit 0
fi
script_dir=$(cd "$(dirname "$0")" && pwd)
bash "$script_dir/classify-main-delivery.sh" "$base" "$target"
