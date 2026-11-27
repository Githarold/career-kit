#!/usr/bin/env bash
# Career Kit 선택 도구 환경 점검 및 설치 도우미
# Overleaf만 사용할 경우 이 스크립트를 실행하지 않아도 됩니다.
set -euo pipefail
export PATH="$HOME/.local/bin:$PATH"

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
echo "=== Career Kit 환경 점검 ==="
echo ""

# 1. LaTeX 엔진 확인 (PDF 자동 빌드용)
echo "[1/3] LaTeX PDF 빌드 엔진 확인..."
if command -v latexmk >/dev/null && command -v xelatex >/dev/null; then
  echo "  ✅ latexmk + xelatex 사용 가능"
elif command -v tectonic >/dev/null; then
  echo "  ✅ tectonic 사용 가능 ($(command -v tectonic))"
elif command -v docker >/dev/null; then
  echo "  ✅ docker 사용 가능 (texlive 이미지로 빌드 가능)"
else
  echo "  ⚠️  로컬 LaTeX 엔진이 없습니다 (Overleaf만 쓰실 거면 설치 불필요)."
  echo "     가장 가벼운 설치 방법 (tectonic):"
  echo "     - macOS: brew install tectonic"
  echo "     - Linux: curl --proto '=https' --tlsv1.2 -fsSL https://drop-sh.fullyjustified.net | sh && mv tectonic ~/.local/bin/"
fi
echo ""

# 2. PDF 텍스트/페이지 검증 도구 확인
echo "[2/3] PDF 검증 도구(poppler) & Python 확인..."
if command -v pdftotext >/dev/null && command -v pdfinfo >/dev/null; then
  echo "  ✅ pdftotext, pdfinfo 사용 가능"
else
  echo "  ⚠️  pdftotext/pdfinfo 미설치 (macOS: brew install poppler / Ubuntu: sudo apt install poppler-utils)"
fi
if command -v python3 >/dev/null; then
  echo "  ✅ python3 사용 가능 (자소서 글자수 계산용)"
else
  echo "  ⚠️  python3 미설치"
fi
echo ""

# 3. Node.js & career-ops 의존성 (공고 스캔, URL 체크, 사실 검증용)
echo "[3/3] Node.js & career-ops 스크립트 도구 확인..."
if command -v node >/dev/null && command -v npm >/dev/null; then
  echo "  ✅ node $(node -v), npm $(npm -v)"
  if [ -d "$ROOT/tools/career-ops/node_modules" ]; then
    echo "  ✅ tools/career-ops 의존성 이미 설치됨"
  else
    echo "  📦 tools/career-ops 의존성을 설치합니다 (npm install)..."
    (cd "$ROOT/tools/career-ops" && npm install)
    echo "  ✅ 설치 완료! 이제 check_facts.sh, check_live.sh, scan.sh를 사용할 수 있습니다."
  fi
else
  echo "  ⚠️  Node.js(22+)가 없습니다. 공고 스캔·URL체크·자동 사실검증을 쓰려면 Node.js를 설치한 뒤 다시 실행하세요."
  echo "     - macOS: brew install node"
  echo "     - Linux/Windows: https://nodejs.org/"
fi

echo ""
echo "=== 점검 완료 ==="
echo "다음 단계: 이 폴더에서 Claude Code를 실행하고 /onboard 를 입력하세요."
