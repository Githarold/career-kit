#!/usr/bin/env bash
# 공고 URL이 아직 열려 있는지 확인합니다.
# 사용: scripts/check_live.sh <url> [url ...]
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
if [ ! -d "$ROOT/tools/career-ops/node_modules" ]; then
  echo "⚠️  tools/career-ops 의존성이 설치되지 않았습니다. 먼저 'bash scripts/setup.sh'를 실행하세요." >&2
  exit 2
fi

mkdir -p "$ROOT/scan/data"
export CAREER_OPS_ROOT="$ROOT/scan"
cd "$ROOT/tools/career-ops"
exec node check-liveness.mjs "$@"
