#!/usr/bin/env bash
set -euo pipefail

sha=0123456789abcdef0123456789abcdef01234567
export GITHUB_REPOSITORY=example/repo GITHUB_SHA="$sha"
gh() {
  [[ "$*" == 'api repos/example/repo/commits/main --jq .sha' ]] || return 2
  case "$MOCK_GH" in
    current) printf '%s\n' "$GITHUB_SHA" ;;
    stale) printf '%s\n' 1111111111111111111111111111111111111111 ;;
    failure) return 1 ;;
    invalid) printf '%s\n' not-a-sha ;;
  esac
}
export -f gh
for scenario in current stale failure invalid; do
  export MOCK_GH="$scenario"
  if bash scripts/check-main-head.sh; then
    [[ "$scenario" == current ]] || { echo "Unexpected success: $scenario" >&2; exit 1; }
  else
    [[ "$scenario" != current ]] || { echo 'Unexpected failure: current' >&2; exit 1; }
  fi
  echo "PASS: $scenario"
done
