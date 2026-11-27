# Claude.ai 웹/앱 (Projects) 3분 세팅 가이드

터미널이나 코딩 도구 설치 없이, **Claude.ai (웹 또는 데스크톱 앱)**에서 바로 쓰는 방법입니다.
*(Claude Pro / Team 등 Projects 기능을 쓸 수 있는 계정이 필요합니다.)*

---

## Step 1. Claude Project 만들기 (1분)
1. [claude.ai](https://claude.ai) 왼쪽 사이드바에서 **Projects** → **New Project** 클릭
2. 프로젝트 이름 입력 (예: `취업·이직 지원`)
3. 오른쪽 **Project instructions** (Set project instructions) 클릭 → [`PROJECT_INSTRUCTIONS.md`](PROJECT_INSTRUCTIONS.md) 파일 내용을 **전체 복사해서 붙여넣기** → 저장

## Step 2. 초기 템플릿 업로드 & 내 프로필 만들기 (3분)
1. 오른쪽 **Project knowledge**에 `knowledge/` 폴더 안의 6개 파일을 먼저 업로드합니다:
   - `master_profile.md`
   - `story_bank.md`
   - `bullet_bank.md`
   - `fit_rubric.md`
   - `resume_map.md`
   - `form_defaults.md`
2. 이 프로젝트 안에서 **새 채팅**을 열고, 내가 가진 기존 자료(이력서 PDF/DOCX, 포트폴리오, 과거 자소서, Overleaf `.tex` 등)를 첨부한 뒤 이렇게 입력합니다:
   ```text
   온보딩 시작해줘. 첨부한 내 이력서 보고 프로필 파일들 세팅해줘.
   ```
   *(기존 이력서가 없어도 괜찮습니다! 그냥 `"온보딩 시작해줘"`라고 치면 인터뷰 형식으로 채워줍니다.)*
3. Claude가 5~6개 짧은 확인 질문을 하면 답해줍니다.
4. Claude가 만들어준 내 맞춤형 `master_profile.md` 등 6개 파일을 다운로드해서, **Project knowledge의 기존 빈 템플릿을 지우고 내 파일들로 교체**합니다.

## Step 3. Overleaf 영문 이력서 템플릿 연결하기 (1분)
1. [Overleaf](https://www.overleaf.com/)에 로그인 → **New Project → Upload Project**
2. 이 폴더에 들어있는 `awesome-cv-starter.zip`을 업로드합니다.
3. 왼쪽 상단 **Menu → Compiler → `XeLaTeX`**로 변경합니다 *(중요! 기본 pdfLaTeX에서는 폰트 에러가 납니다)*.
4. Step 2에서 Claude가 만들어준 `.tex` 내용으로 `resume.tex`와 `resume/*.tex`를 채우면 깔끔한 영문 이력서 PDF가 바로 완성됩니다.

---

## Step 4. 실전 사용법 (매 공고마다 1분!)
세팅이 끝났으면, 앞으로 채용 공고를 볼 때마다 **이 Project 안에서 새 채팅**을 열고 이렇게 쓰세요:

- **채용 공고 분석 + 맞춤 Resume 뽑기**:
  > *(공고 링크나 JD 텍스트를 붙여넣고)*
  > "이 포지션 적합도 분석하고 Overleaf resume 수정안 뽑아줘."

- **자소서 / 지원 폼까지 한 번에**:
  > *(JD + 지원서 문항과 글자수 제한을 붙여넣고)*
  > "적합도 분석, Overleaf 수정안, 자소서 초안까지 지원 가이드 한 번에 만들어줘."

- **새 프로젝트나 수상이 생겼을 때**:
  > "프로필 업데이트해줘: 이번 달에 OOO 프로젝트 끝냈고..."
  > *(Claude가 갱신해준 `.md` 파일로 Project knowledge를 교체하면 항상 최신 상태 유지!)*

---

## 팁
- 한 공고마다 **새 채팅**을 여는 것이 가장 깔끔합니다 (이전 공고 맥락이 섞이지 않음).
- Claude.ai 설정에서 **Analysis tool / Code execution**을 켜두면 자소서 글자수를 Python으로 정확하게 계산해줍니다.
- 로컬에서 PDF를 자동으로 빌드하고 공고 스캔·자동 팩트체크까지 쓰고 싶어지면, 언제든 같은 파일들을 **Claude Code** 폴더(`profile/`, `resume/base/`)에 그대로 옮겨서 확장할 수 있습니다!
