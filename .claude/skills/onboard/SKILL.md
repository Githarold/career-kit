---
name: onboard
description: 처음 이 워크스페이스를 시작할 때 기존 이력서(PDF/DOCX/Overleaf), 포트폴리오, 과거 자소서, 또는 인터뷰를 통해 profile/* 파일들과 resume/base/(Awesome-CV)를 한 번에 구축한다. 사용자가 "/onboard", "초기 세팅", "프로필 만들어줘", "내 이력서 import해줘" 등을 요청할 때 사용한다.
---

# /onboard: 내 커리어 프로필 & 이력서 초기 세팅

목표: 멘티가 가진 원자료(기존 이력서, 포트폴리오, 메모 등)와 짧은 Q&A만으로 `profile/*` 전체와 `resume/base/`(Awesome-CV)를 **사실 기반으로 완벽히 세팅**해, 바로 `/apply`를 쓸 수 있는 상태로 만든다.

## 0. 기존 자료 스캔
1. 먼저 `references/` 폴더에 사용자가 넣어둔 파일이 있는지 확인한다 (`ls -la references/`).
2. 사용자가 채팅으로 첨부하거나 붙여넣은 파일/텍스트(기존 이력서 PDF/DOCX, Overleaf zip/tex, LinkedIn 프로필, 과거 자소서, 노션 메모 등)를 모두 읽는다.
3. 이미 `profile/master_profile.md`에 내용이 일부 채워져 있으면 덮어쓰기 전에 기존 내용을 보존하면서 병합할지 확인한다.

## 1. 핵심 확인 질문 (한 번에 모아서 5~7개 이내로)
원자료만으로 알 수 없는 항목만 골라서 **한 번에 모아서** 질문한다 (이미 자료에 있는 것은 다시 묻지 않는다):
1. **타겟 직무 & 목표 회사군**: 어떤 포지션(예: Backend, AI/ML, PM, Solutions 등)과 회사군(국내 대기업 / 네카라쿠배 / 외국계 / 스타트업)을 노리는지?
2. **정규직 경력 시작일 / 신입 여부**: 하드 필터(연차 계산) 기준. 인턴·연구실·병역특례는 별도 구분.
3. **어학 성적 & 영어 면접 가능 여부**: OPIc/TOEIC 등 + 영어 인터뷰 가능 수준.
4. **기밀 / 익명화 규칙**: 현 직장·이전 직장 고객사명, 사내 프로젝트명 중 공개하면 안 되는 것이 있는지?
5. **역할 경계 & 수치 확인**: 팀 프로젝트/경력 중 본인 기여 범위가 모호하거나 수치가 빠져 있는 핵심 항목 2~3개만 콕 집어 확인.
6. **Overleaf / Resume 기본 설정**: 기존 Overleaf 소스(`.zip`)가 있는지, 아니면 기본 Awesome-CV 템플릿(`resume/base/`)을 본인 내용으로 새로 채울지? (목표 페이지 수: 1페이지 vs 2페이지)

> 사용자가 자료가 거의 없는 상태라면, 학력 → 경력/인턴 → 핵심 프로젝트 2~3개 → 기술스택 → 수상/어학 순으로 부담 없이 대화형 인터뷰를 2~3턴에 나눠 진행한다.

## 2. 파일 일괄 생성 및 업데이트
사용자의 답변을 받으면 아래 파일들을 **사실만 사용해** 일관되게 작성한다 (추측으로 숫자나 기술을 지어내지 않는다):

1. **`profile/master_profile.md`** (SSOT)
   - 기본 정보(단, 주소·생년월일·주민번호·학번 등 민감 PII는 적지 않음), 학력, 경력, 프로젝트, 수상/논문/자격증
   - 하단 `⚠️ 정합성·기밀·표현 주의사항`에 역할 경계, 익명화 대상, 수치 사용 규칙을 명시
2. **`profile/story_bank.md`**
   - 경력·프로젝트에서 자소서/면접용 STAR 에피소드 `E1`~`E6+` 추출
   - 문항 유형별 추천 에피소드 매핑 표 작성
3. **`profile/bullet_bank.md`**
   - `master_profile.md`의 사실만으로 직무 각도 태그별 영문 bullet 후보, Summary 후보 2~3개, Skills 재배열 후보 작성
   - 모든 bullet은 강한 동사로 시작, 가능하면 정량 결과 포함, 1~2줄 분량
4. **`profile/fit_rubric.md`**
   - `2. 하드 필터`에 본인 정규직 경력 시작일, 학위, 어학 조건 반영
   - `4. 지원자 프로필 요약`에 본인만의 공통 강점, 약점/리스크, 포지션별 강약 작성
5. **`profile/form_defaults.md`**
   - 국내 지원서 반복 항목(학력, 학업 특기사항, 병역, 회사별 500자 경력 요약, 수상 표, 어학) 채우기
6. **`profile/cv-facts.json`**
   - `forbidden_phrases`: 본인이 쓰면 안 되는 과장 표현(예: `"built from scratch"` 등)
   - `warn_phrases`: 익명화 대상 고객사명·사내 시스템명 등 지원처마다 확인이 필요한 단어
7. **`resume/base/` (Awesome-CV)**
   - 사용자가 Overleaf zip을 제공했다면 `resume/base/`에 풀어 정본으로 삼고, 아니면 `resume/base/resume.tex`와 `resume/base/resume/{experience,projects,skills,education,awards,summary}.tex`를 본인 내용으로 작성한다.
   - LaTeX 특수문자(`%`, `&`, `#`, `_`) 이스케이프를 철저히 지킨다.
8. **`profile/resume_map.md`**
   - 실제 `resume/base/` 파일 구조와 각 항목 ID(`E1`, `E2`, `P1`, `P2` 등), 검색어, 현재 페이지 수 및 줄 예산을 정확히 기록한다.

## 3. 검증 빌드 및 마무리
1. 로컬에 LaTeX 엔진(`xelatex`, `tectonic`, `docker` 중 하나)이 있다면:
   ```bash
   scripts/build_resume.sh resume/base/resume.tex resume/out
   ```
   을 실행해 빌드 성공 여부와 페이지 수(`pdfinfo` / `pdftotext -layout`)를 확인한다. 넘침이 있으면 1~2페이지 목표에 맞게 조정한다.
2. 엔진이 없다면 Overleaf에 `resume/base/`를 업로드해 Compiler를 **XeLaTeX**로 맞추는 방법을 안내한다.
3. 마지막으로 요약 보고:
   - 생성/업데이트된 파일 목록과 링크
   - 사용자가 직접 한 번 더 검수해야 할 수치·역할 경계 항목 체크리스트
   - 바로 다음 단계 안내: `"이제 아무 채용공고 링크나 JD를 붙여넣고 /apply 를 입력하면 됩니다!"`
