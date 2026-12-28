#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
log=$(mktemp "${TMPDIR:-/tmp}/checks.XXXXXX")
trap 'rm -f "$log"' EXIT

step() {
  local name=$1 began=$SECONDS rc=0
  shift
  "$@" >"$log" 2>&1 </dev/null || rc=$?
  if [ "$rc" -eq 0 ]; then
    grep '^Warning: ' "$log" || true
    echo "ok    $((SECONDS - began))s  $name"
    return 0
  fi
  cat "$log"
  echo "FAIL  $((SECONDS - began))s  $name: $*"
  [ "$rc" -ne 127 ] || exit 2
  exit 1
}

if ! command -v npm >/dev/null; then
  echo "checks: npm is missing" >&2
  exit 2
fi

step release-config node scripts/verify-release-config.ts
step install npm ci
step typecheck npm run typecheck
step unit-tests npm test
step build npm run build
step pack npm run verify:pack
step chromium npx playwright install chromium
step e2e npm run test:e2e:mock
echo "passed in ${SECONDS}s"
