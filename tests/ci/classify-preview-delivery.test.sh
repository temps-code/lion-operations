#!/usr/bin/env bash
set -euo pipefail
script="$(cd "$(dirname "$0")/../.." && pwd)/scripts/classify-preview-delivery.sh"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
git init -q
git config user.email test@example.com
git config user.name test
printf base > app
git add app && git commit -qm base
base=$(git rev-parse HEAD)
mkdir docs
printf docs > docs/a.md
git add docs && git commit -qm docs
target=$(git rev-parse HEAD)
check() { local actual; actual=$(bash "$script" "$1" "$2"); [[ "$actual" == "$3" ]] || { echo "expected $3, got $actual" >&2; exit 1; }; }
check "$base" "$target" skip
check "$target" "$target" deploy
check invalid "$target" deploy
check "$base" invalid deploy
printf code >> app
git add app && git commit -qm code
code=$(git rev-parse HEAD)
check "$target" "$code" deploy
check "$base" "$code" deploy
echo 'preview classifier tests passed'
