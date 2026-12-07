#!/usr/bin/env bash
set -u
base=${1-}
target=${2-}
if [[ ! $base =~ ^[0-9a-f]{40}$ || ! $target =~ ^[0-9a-f]{40}$ ]] ||
  ! git cat-file -e "$base^{commit}" 2>/dev/null ||
  ! git cat-file -e "$target^{commit}" 2>/dev/null ||
  ! git merge-base --is-ancestor "$base" "$target"; then
  echo deploy
  exit 0
fi
list=$(mktemp) || { echo deploy; exit 0; }
trap 'rm -f "$list"' EXIT
if ! git diff --no-renames --name-only -z "$base" "$target" -- > "$list"; then
  echo deploy
  exit 0
fi
while IFS= read -r -d '' path; do
  case "$path" in
    docs/*|.github/pull_request_template.md|.github/PULL_REQUEST_TEMPLATE/*|.github/ISSUE_TEMPLATE/*) ;;
    README*.md|CONTRIBUTING*.md) [[ $path != */* ]] || { echo deploy; exit 0; } ;;
    *) echo deploy; exit 0 ;;
  esac
done < "$list"
echo skip
