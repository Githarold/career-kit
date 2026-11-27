---
name: apply
description: 새 채용 공고의 JD와 지원 폼(문항, 입력 칸)을 받아 적합도·합격 가능성 판단, Overleaf resume 수정안(파일/문장 단위) 및 PDF 빌드, 폼 칸별 입력 가이드와 자소서 초안을 담은 guide.md를 만든다. 사용자가 JD, 채용 공고 링크, 지원서 양식, 자소서 문항을 주거나 "이 포지션 지원", "적합도 봐줘", "폼 어떻게 채워" 같은 요청을 하면 사용한다.
---

# /apply: 지원 가이드 생성

입력: JD(텍스트, 링크, PDF, 스크린샷)와 지원 폼(칸 목록, 문항, 글자수 제한). 폼이 없으면 JD만으로 1~3단계를 진행하고 폼을 요청한다.
산출물: `applications/YYYY-MM_<company>_<role>/guide.md` 하나에 모든 결과를 모은다. 채팅에는 TL;DR 요약과 파일 링크만 간결히 쓴다.

## 0. 준비 (먼저 읽기)
반드시 읽을 것:
- `profile/master_profile.md` (사실 SSOT, `⚠️ 정합성·기밀·표현 주의사항` 포함)
- `profile/fit_rubric.md`
- `profile/resume_map.md`

> 만약 `profile/master_profile.md`에 아직 `<이름>` 같은 초기 템플릿 플레이스홀더가 남아 있다면, 분석을 억지로 진행하지 말고 먼저 `/onboard`로 프로필을 채우자고 안내한다.

필요할 때 읽을 것:
- `profile/bullet_bank.md` (resume 수정)
- `profile/story_bank.md` (자소서)
- `profile/form_defaults.md` (폼 기본값)
- `profile/past_applications.md` (비슷한 과거 지원서 참고)

## 1. 접수
- 폴더 생성: `applications/YYYY-MM_<company>_<role>/` (영문 소문자, 하이픈). `applications/_template/`을 참고해 `jd.md`에 JD 원문, 마감, 링크, 제출물 목록을 저장한다.
- 링크는 WebFetch로 가져온다. 실패하거나 로그인이 필요하면 사용자에게 JD 붙여넣기를 요청한다. PDF와 이미지는 Read로 읽는다.
- 링크가 있고 `tools/career-ops/node_modules`가 설치되어 있으면 `scripts/check_live.sh <url>`로 공고가 아직 열려 있는지 먼저 확인한다 (`expired`면 사용자에게 알리고 멈춘다). 미설치 상태면 경고 없이 건너뛴다.
- 지원 폼이 주어지면 칸을 표로 정리한다: `#`, 칸 이름, 유형(선택/단답/서술/파일), 제한(자수·바이트), 필수 여부.
- **불명확한 것만 한 번에 모아 질문한다** (예: 글자수가 공백 포함인지 제외인지, 국문인지 영문인지, 신입인지 경력인지). 추측 가능한 것은 가정을 명시하고 진행한다.

## 2. 적합도와 합격 가능성 (`fit_rubric.md` 적용)
- **순서 엄수 (편향 방지)**:
  1. 먼저 **JD만 보고** 각 요구사항에 중요도 태그(`critical / high / meaningful / preferred`)와 근거 태그(`stated / structural / inferred`)를 붙인다.
     - `stated`: JD가 필수라고 적었거나 제목에 있음 → JD 원문을 그대로 인용한다.
     - `structural`: 섹션 위치·반복으로 드러남 (예: 책임 목록 첫 줄, 여러 번 반복).
     - `inferred`: 시장 지식으로 추정 → **절대 `critical`/`high`나 필수 가중치로 올리지 않는다.** 하드 필터 근거로도 쓰지 않는다.
  2. 그다음 `profile/master_profile.md`를 대조해 근거 경험과 매칭(`●`/`◐`/`○`)을 채운다.
- 중요도 태그는 매칭 점수 계산에 쓰지 않는다 (점수는 `fit_rubric.md` 공식 그대로). 면접 준비 우선순위용이다.
- `critical`/`high`인데 `◐`·`○`인 항목마다 면접 리스크 한 줄과 완화책을 쓴다.
- 매칭 점수(0–100), 하드 필터, 보정 요소, **서류 합격 가능성 범위(%)**와 근거 3줄을 작성한다.
- **레버**: 무엇을 하면 합격 확률이 오르는지 (resume 각도, 리퍼럴, 포트폴리오/GitHub 보강 등).
- **리스크와 예상 면접 질문 3~5개** (갭 항목과 짧은 재직 기간/전환 사유 질문 포함).
- **솔직하게 쓴다.** 맞지 않으면 "비추천"이라고 말하고, 그럼에도 지원한다면 어떻게 포지셔닝해야 하는지까지 쓴다.

## 3. Resume 맞춤 수정안 (Overleaf + 로컬 검증 빌드)
- 포지셔닝 한 문장과 각도 태그를 정한다.
- 수정마다 다음 형식을 쓴다 (`resume_map.md`의 파일·항목 ID 사용):
  ```markdown
  ### R1. [필수] `resume/experience.tex` › E1 › bullet 교체
  - 찾기: `기존 문장 앞부분 검색어`
  - 변경: (교체/추가/삭제/순서 이동)
  ```latex
  \item {새 문장}
  ```
  - 이유: JD의 "<키워드/요구사항>"에 대응
  ```
- 우선순위를 붙인다: **필수** / **권장** / **선택**. 3~8개 정도로 "조금씩" 고친다.
- **절대 원칙**: `bullet_bank.md`에 있거나 `master_profile.md`로 뒷받침되는 사실만 쓴다. JD 키워드라도 경험이 없으면 넣지 않고 갭으로 분류한다. `master_profile.md`의 기밀·역할 경계 규칙을 지킨다.
- 영어 bullet 스타일: 강한 동사로 시작, 정량 결과 포함, 1~2줄 이하 (3줄 금지). LaTeX 특수문자(`%`, `&`, `#`, `_`) 이스케이프 확인.
- **복사 및 검증 빌드**:
  1. `cp -r resume/base applications/<dir>/resume`로 템플릿 전체를 복사해 수정안을 그대로 적용한다 (**`resume/base/`는 직접 수정하지 않는다**).
  2. 로컬에 LaTeX 엔진(`latexmk/xelatex`, `tectonic`, `docker` 중 하나)이 있으면 `scripts/build_resume.sh applications/<dir>/resume/resume.tex applications/<dir>/out`으로 빌드한다.
     - `pdftotext -layout`과 `pdfinfo`(가능 시 `pdftoppm -png`)로 페이지 수, 1페이지 넘침, 3줄 bullet, 깨진 글자를 확인한다. 넘치면 줄 예산을 조정해 재빌드한다.
     - 결과 PDF를 `applications/<dir>/out/Resume_<EnglishName>_<Company>.pdf`로 복사하고 `guide.md`에 경로를 적는다. (영문명은 `resume.tex`의 `\name{First}{Last}`에서 가져와 공백을 `_`로 바꾼다.)
  3. 로컬 LaTeX 엔진이 없으면: 수정된 `.tex` 파일을 `applications/<dir>/resume/`에 저장하고, Overleaf에서 `R1~Rn`만 그대로 반영해 컴파일할 수 있도록 안내한다.
  4. **사실 검증**: `tools/career-ops/node_modules`가 설치되어 있으면 `scripts/check_facts.sh applications/<dir>`을 실행한다. exit 1이면 `bullet_bank.md`와 `resume/base`에 없는 수치·주장이 들어간 것이므로 수정하거나 근거를 먼저 추가한다. `warn_phrases` 경고는 지원처 성격에 맞게 익명화 여부를 확인한다.

## 4. 폼 입력 가이드 & 자소서 / Additional Information
- 1단계의 폼 칸 표를 따라 **칸마다** 작성한다:
  - 선택형·단답: 입력값 (`form_defaults.md` 기준). 개인 식별 정보 칸은 `"직접 입력"`으로 표시.
  - 서술형: 바로 복사해서 붙여넣을 수 있는 완성 답안 (코드블록 없이 본문만), 그 아래 `(공백 포함 N자 / 제한 M자)`, 사용 에피소드 ID 표기.
  - 파일 첨부: 제출할 파일명 (생성한 resume PDF, 증빙 파일 등).
- **자소서 원칙**:
  - 문항마다 다른 메인 에피소드를 쓴다 (`story_bank.md` 매핑 표 참고). **한 지원서 안에서 같은 메인 에피소드 중복 금지.**
  - 제한의 **90~100%** 분량으로 쓴다. 글자수는 반드시 `python3 -c 'import sys;print(len(sys.stdin.read().strip()))'`로 정확히 센다. 바이트 제한이면 UTF-8 바이트 수를 센다.
  - 회사·직무 리서치가 필요한 문항(지원동기 등)은 WebSearch로 회사의 최근 제품·뉴스를 확인해 구체적으로 연결하고, 출처를 `guide.md` 하단에 적는다.
  - 국문은 자연스러운 `"~했습니다"`체로 쓰고, 과도한 병렬·추상적 미사여구·상투적 마무리 등 AI 티 나는 표현을 제거한다.
  - `master_profile.md` 하단 `⚠️ 주의사항`을 반드시 준수한다.
- **영문 Additional Information**: 3~6문장으로 간결하게 쓰고, JD 핵심 키워드 2~3개와 본인 근거 경험을 연결한다.

## 5. 마무리
- `guide.md` 맨 위에 **TL;DR** (적합도 점수, 합격 가능성 범위, 권장 여부, 한 줄 포지셔닝, 할 일 체크리스트)을 둔다.
- 대화 중 새로 알게 된 경력 사실·성과가 있으면 `profile/master_profile.md`에 출처와 함께 반영한다.
- 채팅 응답: TL;DR 몇 줄 + `guide.md` 및 PDF 경로 링크. 사용자가 직접 결정할 항목(희망연봉, 입사 가능일, 익명화 수위 등)만 마지막에 모아서 질문한다.
- **제출과 이메일 발송은 반드시 사용자가 직접 한다.**
