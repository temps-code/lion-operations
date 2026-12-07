#!/usr/bin/env bash
set -euo pipefail
script="$(cd "$(dirname "$0")/../.." && pwd)/scripts/classify-main-delivery.sh"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
git init -q
git config user.email test@example.com
git config user.name test
mkdir -p docs
printf base > app
git add app && git commit -qm base
base=$(git rev-parse HEAD)
printf docs > docs/guide.png
git add docs && git commit -qm docs
docs=$(git rev-parse HEAD)
check() { local actual; actual=$(bash "$script" "$1" "$2"); [[ "$actual" == "$3" ]] || { echo "expected $3, got $actual" >&2; exit 1; }; }
check "$base" "$docs" skip
printf code >> app
git add app && git commit -qm code
code=$(git rev-parse HEAD)
check "$docs" "$code" deploy
printf more >> docs/guide.png
git add docs && git commit -qm more
target=$(git rev-parse HEAD)
check "$docs" "$target" deploy
check "$base" "$target" deploy
check invalid "$target" deploy
check 0000000000000000000000000000000000000000 "$target" deploy
mkdir -p supabase/migrations
printf sql > supabase/migrations/test.sql
git add supabase && git commit -qm migration
check "$target" "$(git rev-parse HEAD)" deploy
migration=$(git rev-parse HEAD)
mkdir -p .github/ISSUE_TEMPLATE .github/PULL_REQUEST_TEMPLATE
printf template > .github/pull_request_template.md
printf template > .github/ISSUE_TEMPLATE/bug.yml
printf template > .github/PULL_REQUEST_TEMPLATE/feature.md
printf root > README.extra.md
printf root > CONTRIBUTING.es.md
printf unusual > "docs/$(printf 'odd\nname').png"
git add .github README.extra.md CONTRIBUTING.es.md docs && git commit -qm templates
templates=$(git rev-parse HEAD)
check "$migration" "$templates" skip
# A rename out of docs must expose both paths, not just the old path.
git mv docs/guide.png moved.png
git commit -qm rename
renamed=$(git rev-parse HEAD)
check "$templates" "$renamed" deploy
# A full, existing commit outside target's ancestry is not a trusted base.
unrelated=$(printf unrelated | git commit-tree "$(git rev-parse HEAD^{tree})")
check "$unrelated" "$renamed" deploy
check "$renamed" "$templates" deploy
check '' "$renamed" deploy
check "$templates" invalid deploy
mkdir -p READMEdir
printf code > READMEdir/file.md
git add READMEdir && git commit -qm nested
check "$renamed" "$(git rev-parse HEAD)" deploy
echo 'classifier tests passed'
