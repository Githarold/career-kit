#!/usr/bin/env bash
# 지원 폴더의 영문 resume가 사실 근거(profile/bullet_bank.md + resume/base)에 없는 수치·주장을 쓰는지 검사합니다.
# 사용: scripts/check_facts.sh applications/<dir>
# 경고/금지 문구는 profile/cv-facts.json 에서 설정합니다.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
APP="${1:?usage: check_facts.sh applications/<dir>}"

if [ ! -d "$ROOT/tools/career-ops/node_modules" ]; then
  echo "⚠️  tools/career-ops 의존성이 설치되지 않았습니다. 먼저 'bash scripts/setup.sh'를 실행하세요." >&2
  exit 2
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

strip() { sed -E 's/(^|[^\\])%.*$/\1/' "$@"; }   # LaTeX 주석 제거
strip "$ROOT/$APP"/resume/resume/{summary,experience,projects,awards,education,skills}.tex 2>/dev/null > "$TMP/generated.tex"
{ cat "$ROOT/profile/bullet_bank.md"; strip "$ROOT"/resume/base/resume/*.tex; } > "$TMP/sources.md"

export CAREER_OPS_ROOT="$TMP"
cd "$ROOT/tools/career-ops"
node verify-cv-facts.mjs "$TMP/generated.tex" --source "$TMP/sources.md" --config "$ROOT/profile/cv-facts.json"
