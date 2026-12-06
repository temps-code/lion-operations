#!/usr/bin/env bash
set -euo pipefail

: "${GITHUB_REPOSITORY:?GITHUB_REPOSITORY is required}" "${GITHUB_SHA:?GITHUB_SHA is required}"
if ! head_sha=$(gh api "repos/$GITHUB_REPOSITORY/commits/main" --jq .sha); then
  echo 'Unable to query the current main revision.' >&2
  exit 1
fi
if [[ ! "$head_sha" =~ ^[0-9a-f]{40}$ || ! "$GITHUB_SHA" =~ ^[0-9a-f]{40}$ ]]; then
  echo 'Invalid main or workflow revision SHA.' >&2
  exit 1
fi
if [[ "$head_sha" != "$GITHUB_SHA" ]]; then
  echo 'Workflow revision is no longer the head of main.' >&2
  exit 1
fi
