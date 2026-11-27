# CLAUDE.md: Career Kit (취업·이직 지원 워크스페이스)

경력·프로젝트를 체계적으로 관리하고, 채용 공고(JD)와 지원 폼을 받아 아래 세 가지를 자동으로 수행하는 워크스페이스입니다.
1. **직무 적합성 및 서류 합격 가능성 판단** (솔직한 갭 분석 + 면접 리스크)
2. **Resume 맞춤 수정 및 PDF 빌드** (Awesome-CV / Overleaf 원본 기반)
3. **자소서 / 지원 폼 / Additional Information 작성** (에피소드 중복 방지 + 글자수 엄수)

> **처음 시작하는 경우**: `profile/master_profile.md`에 아직 `<이름>` 플레이스홀더가 남아 있다면, 먼저 `/onboard` 스킬(`.claude/skills/onboard/SKILL.md`)을 실행해 내 프로필과 이력서 베이스를 구축하세요.

## 디렉토리 구조
```
profile/master_profile.md    # 경력·학력·프로젝트 사실의 기준(SSOT). 숫자·날짜·직함은 여기 값만 사용
profile/story_bank.md        # STAR 에피소드(E1~En), 문항 유형별 매핑, 검증된 문장
profile/bullet_bank.md       # 직무 각도별 영문 bullet, summary, skills 후보
profile/fit_rubric.md        # 적합도 점수, 하드 필터, 합격 가능성 산정 기준
profile/resume_map.md        # Overleaf / resume/base 파일·항목 지도, 페이지 예산
profile/form_defaults.md     # 국내 지원 폼 반복 입력 기본값
profile/past_applications.md # 과거 지원 이력 인덱스
profile/cv-facts.json        # 사실 검증 스크립트용 금지·경고 문구 설정
.claude/skills/onboard/      # /onboard: 기존 이력서/인터뷰로 profile/* 및 resume/base 자동 구축
.claude/skills/apply/        # /apply: JD·폼 → 적합도·Resume 수정안·PDF 빌드·자소서 guide.md 생성
.claude/skills/update-profile/ # /update-profile: 새 경력·프로젝트·수상 발생 시 프로필 일괄 동기화
.claude/skills/scan/         # /scan: 타겟 회사 채용 공고 자동 스캔 및 정리
references/                  # 원자료 (기존 이력서, 포트폴리오, 과거 자소서 등 — gitignore 대상)
resume/base/                 # Awesome-CV 원본 소스 (정본. 직접 수정은 기본 이력서 갱신 시에만)
resume/variants/             # 직무 계열별 재사용 변형본
applications/_template/      # jd.md, fit.md, guide.md, answers.md
applications/YYYY-MM_회사_포지션/
opportunities/               # 공고 스캔 결과 요약 (YYYY-MM-DD_scan.md)
scan/portals.yml             # 스캐너 대상 회사·직무 필터 설정
scripts/setup.sh             # 선택 도구(LaTeX/Node) 환경 점검 및 설치 안내
scripts/build_resume.sh      # XeLaTeX 빌드 (latexmk/xelatex > tectonic > docker)
scripts/check_facts.sh       # 영문 resume 수치·주장 사실 검증
scripts/check_live.sh        # 공고 URL 마감 여부 확인
scripts/scan.sh              # 공고 스캔 실행 (career-ops)
tools/career-ops/            # career-ops-hq/career-ops(MIT) 최소 벤더링 (수정 금지)
claude-web/                  # Claude.ai 웹/앱 Projects용 번들
```

## 핵심 워크플로우

### 1. 초기 세팅 → `/onboard`
- 기존 이력서(PDF/DOCX/Overleaf zip), 경력기술서, 포트폴리오, 메모를 넘기거나 질문에 답하면 `profile/*`와 `resume/base/*`를 한 번에 채워줍니다.

### 2. 새 공고 지원 → `/apply`
> **JD나 채용 공고 링크, 지원 폼을 받으면 `.claude/skills/apply/SKILL.md`를 따릅니다.**
- 결과는 `applications/YYYY-MM_<company>_<role>/guide.md` 하나에 모으고, 채팅에는 TL;DR과 파일 링크만 간결히 보고합니다.
- `resume/base/`는 지원 건마다 `applications/<dir>/resume/`로 **전체 복사**해 수정합니다(`fonts/` 상대 경로 때문). **지원 건 맞춤 수정 시 `resume/base/`를 직접 덮어쓰지 않습니다.**
- 로컬에 LaTeX 엔진(`tectonic`/`xelatex`/`docker`)이 있으면 PDF를 자동 빌드해 페이지 수와 줄 넘침을 검증하고, 없으면 Overleaf에 바로 붙여넣을 수 있는 파일/문장 단위 diff와 수정된 `.tex` 파일을 제공합니다.

### 3. 경력·프로젝트 업데이트 → `/update-profile`
- 새 프로젝트, 성과 수치, 수상, 직무 변경이 생기면 `/update-profile`로 `master_profile.md`를 중심으로 나머지 뱅크 파일과 `resume/base/`를 일관되게 업데이트합니다.

### 4. 공고 탐색 (선택) → `/scan`
- `scan/portals.yml`에 관심 회사와 키워드를 설정한 뒤 `scripts/scan.sh --dry-run`으로 신규 공고를 확인합니다.

## 반드시 지킬 원칙
- **사실 무결성 (Zero Hallucination)**: `profile/master_profile.md`에 없는 경험·기술·수치를 절대 지어내지 않습니다. 불확실한 사실은 반드시 사용자에게 먼저 확인합니다.
- **정합성·역할 경계**: `master_profile.md` 하단 `⚠️ 정합성·기밀·표현 주의사항`을 매번 확인합니다. 한 지원서 안에서 수치가 서로 모순되지 않게 하고, 팀 성과를 개인 단독 성과로 과장하지 않습니다.
- **솔직한 적합도 판단**: 무조건 "지원 추천"으로 결론 내지 않습니다. 갭이 크면 크다고 말하고 보완 레버를 제시합니다.
- **기밀 및 개인정보 보호**: 현 직장·이전 직장의 비공개 고객사명과 사내 자료는 쓰지 않습니다. 주소, 생년월일, 주민번호, 학번 등은 저장소에 기록하지 않고 지원 폼에 직접 입력합니다.
- **최종 제출은 사용자 직접 수행**: AI가 대신 지원서를 제출하거나 이메일을 발송하지 않습니다.

## Overleaf 연동
- **시작하기**: Overleaf → New Project → Upload Project에 `claude-web/awesome-cv-starter.zip` (또는 본인 `resume/base/` zip)을 올리고, **Menu → Compiler → XeLaTeX**로 설정합니다.
- **동기화**: Overleaf에서 수정한 경우 Menu → Download → Source(zip)로 받아 `resume/base/`에 덮어쓴 뒤 `profile/resume_map.md`를 업데이트합니다.
