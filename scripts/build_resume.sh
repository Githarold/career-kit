#!/usr/bin/env bash
# Resume .tex를 PDF로 빌드합니다 (XeLaTeX 계열).
# 사용법: scripts/build_resume.sh <path/to/resume.tex> [outdir]
# 엔진 우선순위: 로컬 latexmk/xelatex > tectonic > Docker(texlive)
set -euo pipefail
export PATH="$HOME/.local/bin:$PATH"

tex="${1:?usage: build_resume.sh <file.tex> [outdir]}"
texdir="$(cd "$(dirname "$tex")" && pwd)"
texname="$(basename "$tex")"
outdir="$(mkdir -p "${2:-$texdir/out}" && cd "${2:-$texdir/out}" && pwd)"

# \input 등으로 쓰이는 base 리소스(.cls, 폰트)를 찾을 수 있게 한다
base="$(cd "$(dirname "$0")/../resume/base" && pwd)"
export TEXINPUTS="$texdir//:$base//:${TEXINPUTS:-}"

cd "$texdir"
if command -v latexmk >/dev/null && command -v xelatex >/dev/null; then
  latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir="$outdir" "$texname"
elif command -v tectonic >/dev/null; then
  tectonic -X compile --outdir "$outdir" "$texname"
elif command -v docker >/dev/null; then
  docker run --rm -u "$(id -u):$(id -g)" \
    -v "$texdir":/work -v "$base":/base:ro -v "$outdir":/out -w /work \
    -e TEXINPUTS="/work//:/base//:" -e HOME=/tmp \
    texlive/texlive:latest \
    latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir=/out "$texname"
else
  echo "⚠️  로컬 LaTeX 엔진이 없습니다 (latexmk/xelatex, tectonic, docker 중 하나 필요)." >&2
  echo "   설치 안내: bash scripts/setup.sh (또는 수정된 .tex를 Overleaf에서 XeLaTeX로 빌드하세요)" >&2
  exit 1
fi

pdf="$outdir/${texname%.tex}.pdf"
echo "✅ $pdf"
command -v pdfinfo >/dev/null && pdfinfo "$pdf" | grep -E '^Pages' || true
