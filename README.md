# Career Kit — Claude 기반 취업·이직 지원 워크스페이스

내 경력·프로젝트·에피소드를 한 곳에서 체계적으로 관리하고, **채용공고 링크나 JD를 붙여넣기만 하면**:
1. **솔직한 직무 적합도 & 서류 합격 가능성 분석** (요구사항 매칭표 + 하드 필터 + 예상 면접 질문)
2. **JD 맞춤 Resume 수정안 & PDF 빌드** (Awesome-CV / Overleaf 기반, 없는 경력 지어내기 금지)
3. **자소서 / 지원 폼 칸별 입력 가이드** (에피소드 중복 방지 + 정확한 글자수 계산)
4. *(선택)* **관심 회사 채용 공고 자동 스캔** (`scripts/scan.sh`) & **사실 검증** (`scripts/check_facts.sh`)

까지 한 번에 뽑아주는 템플릿입니다. **Claude Code**와 **Claude.ai 웹/앱 (Projects)** 두 환경 모두 지원합니다.

---

## 어떤 환경으로 쓸까요?

| 환경 | 추천 대상 | 지원 기능 | 시작 방법 |
|---|---|---|---|
| **Option A. Claude Code** (터미널 / VS Code / Desktop) | 로컬 PDF 자동 빌드, 사실 검증, 공고 스캔까지 풀 기능 사용 | 전체 기능 (`/onboard`, `/apply`, `/update-profile`, `/scan`, 로컬 PDF 빌드, 팩트체크) | 아래 [Option A](#option-a-claude-code로-시작하기-풀-기능) 참고 |
| **Option B. Claude.ai 웹/앱** (Projects) | 설치 없이 브라우저/앱에서 3분 만에 바로 시작하고 싶은 분 | `/onboard`, `/apply`, `/update-profile`, Overleaf 수정안, 자소서/폼 가이드 | [`claude-web/SETUP_GUIDE.md`](claude-web/SETUP_GUIDE.md) 참고 |

---

## Option A. Claude Code로 시작하기 (풀 기능)

### 1) 프로젝트 가져오기
- GitHub에서 **Use this template**으로 내 비공개(Private) 저장소 생성 후 클론하거나, 전달받은 ZIP 압축을 풉니다.
- ⚠️ **중요**: 개인 이력서와 경력 정보가 들어가므로 GitHub에 올릴 경우 반드시 **Private 저장소**로 설정하세요.

### 2) 기존 자료 준비 (선택)
이미 가지고 있는 이력서(PDF/DOCX), Overleaf 소스(`.zip`), 포트폴리오, 과거 자소서가 있다면 `references/` 폴더에 넣어두세요. (없어도 괜찮습니다 — 인터뷰로 채울 수 있어요.)

### 3) Claude Code 실행 및 온보딩 (`/onboard`)
이 폴더에서 Claude Code를 열고 아래처럼 입력합니다:
```text
/onboard
```
또는:
```text
/onboard references/ 폴더에 있는 내 이력서랑 포트폴리오 읽고 프로필 세팅해줘.
```
Claude가 기존 자료를 읽고 부족한 부분만 몇 가지 질문한 뒤, `profile/*` 파일들과 `resume/base/`(Awesome-CV)를 자동으로 채워줍니다.

### 4) 선택 도구 세팅 (PDF 자동 빌드 · 사실 검증 · 공고 스캔)
Overleaf만 쓰실 거면 건너뛰어도 됩니다. 로컬 PDF 자동 빌드와 스크립트 기능을 쓰려면 한 번만 실행하세요:
```bash
bash scripts/setup.sh
```

### 5) 채용 공고 지원하기 (`/apply`)
이제 채용공고 링크나 JD 텍스트(지원 폼 문항 포함)를 붙여넣기만 하면 됩니다:
```text
/apply https://jobs.example.com/12345
```
또는 JD 텍스트/스크린샷을 붙여넣고:
```text
/apply 이 포지션 적합도 분석하고 맞춤 resume랑 자소서 초안까지 guide.md로 만들어줘.
```
완료되면 `applications/YYYY-MM_회사_포지션/guide.md`와 맞춤 PDF(`out/Resume_<Name>_<Company>.pdf`)가 생성됩니다.

---

## Option B. Claude.ai 웹/앱 (Projects)로 시작하기

설치 없이 Claude.ai의 **Projects** 기능만으로도 동일한 워크플로우를 쓸 수 있습니다.
자세한 3분 가이드는 [`claude-web/SETUP_GUIDE.md`](claude-web/SETUP_GUIDE.md)를 열어 따라 하세요.

---

## 일상 관리 명령어

| 하고 싶은 일 | Claude Code | Claude.ai 웹/앱 |
|---|---|---|
| 초기 프로필 + 이력서 세팅 | `/onboard` | "온보딩 시작해줘" (기존 이력서 첨부) |
| 새 공고 분석 + 맞춤 Resume + 자소서 | `/apply <URL 또는 JD>` | JD 붙여넣고 "지원 가이드 만들어줘" |
| 새 프로젝트·수상·경력 추가/수정 | `/update-profile <내용>` | "프로필 업데이트해줘: <내용>" |
| 관심 회사 신규 공고 스캔 | `/scan` 또는 `scripts/scan.sh --dry-run` | — (Claude Code 전용) |

---

## 함께 쓰면 좋은 자매 템플릿: 개인 포트폴리오 웹사이트
- **[portfolio-kit](https://github.com/Githarold/portfolio-kit)** — 이 워크스페이스에서 만든 `profile/master_profile.md`와 이력서 PDF를 그대로 활용해 5분 만에 미니멀 개인 웹사이트(`yourdomain.me`)와 무료 커스텀 이메일(`hi@yourdomain.me`)까지 띄울 수 있는 템플릿입니다 (Porkbun 도메인 구매 + Cloudflare Pages 배포 가이드 포함).

---

## 라이선스 및 출처
- Resume 템플릿: [Awesome-CV](https://github.com/posquit0/Awesome-CV) (CC BY-SA 4.0)
- 공고 스캐너/사실검증 도구(`tools/career-ops/`): [career-ops-hq/career-ops](https://github.com/career-ops-hq/career-ops) (MIT License)
