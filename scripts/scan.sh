#!/usr/bin/env bash
# 관심 회사 채용 공고 스캔. 설정은 scan/portals.yml, 데이터는 scan/data/에 쌓입니다.
# 사용: scripts/scan.sh [--dry-run] [--company NAME] [--since N] ...
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
if [ ! -d "$ROOT/tools/career-ops/node_modules" ]; then
  echo "⚠️  tools/career-ops 의존성이 설치되지 않았습니다. 먼저 'bash scripts/setup.sh'를 실행하세요." >&2
  exit 2
fi

mkdir -p "$ROOT/scan/data"
export CAREER_OPS_ROOT="$ROOT/scan"
cd "$ROOT/tools/career-ops"
exec node scan.mjs --quiet "$@"
