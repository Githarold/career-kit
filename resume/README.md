# resume/

- `base/`: 기준 소스 (Awesome-CV 템플릿, XeLaTeX). **이 파일이 정본입니다.**
  - `resume.tex`: 메인 파일. 섹션은 `resume/*.tex`(experience, education, skills, projects, awards, summary)에 분리되어 있습니다.
  - `awesome-cv.cls`, `fonts/`(Roboto, FontAwesome): 템플릿 클래스와 폰트 파일.
  - 지원 건별 변형이 필요하면 `base/`를 직접 수정하지 않고 `applications/<dir>/resume/`로 복사해서 수정합니다.
- `variants/`: 직무 계열별(예: Backend용, AI용, PM용) 재사용 변형본 보관 폴더.

## Overleaf에서 바로 시작하기
1. Overleaf에 로그인 → **New Project → Upload Project**
2. `claude-web/awesome-cv-starter.zip` (또는 본인 `resume/base/`를 압축한 zip)을 업로드
3. 왼쪽 상단 **Menu → Compiler → XeLaTeX**로 설정 (필수!)
4. Overleaf에서 수정한 뒤 백업하려면 **Menu → Download → Source**로 내려받아 `resume/base/`에 덮어씁니다.

## 로컬 PDF 빌드 (Claude Code 사용 시)
```bash
scripts/build_resume.sh resume/base/resume.tex resume/out
# 또는 지원 건별:
scripts/build_resume.sh applications/<dir>/resume/resume.tex applications/<dir>/out
```
- 엔진 우선순위: 로컬 `latexmk/xelatex` > `tectonic` > `docker (texlive)`
- 가장 가벼운 설치 방법: `tectonic` (`brew install tectonic` 또는 `curl --proto '=https' --tlsv1.2 -fsSL https://drop-sh.fullyjustified.net | sh`)
- `\fontdir[fonts/]`가 상대 경로이므로 지원 건마다 `base/` 전체를 복사해야 폰트를 정상 인식합니다.
