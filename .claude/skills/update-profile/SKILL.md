---
name: update-profile
description: 새 프로젝트 완료, 직무·성과 추가, 수상, 어학 성적 갱신, 이력서 베이스 수정 등 경력 변동이 생겼을 때 profile/* 파일들과 resume/base/를 일관되게 동기화한다. 사용자가 "/update-profile", "프로젝트 추가해줘", "경력 업데이트", "이력서 베이스 수정" 등을 요청할 때 사용한다.
---

# /update-profile: 커리어 프로필 일괄 동기화

목표: 새로운 경험·성과·수상·자격·수치 정정이 생겼을 때 `master_profile.md`(SSOT)를 중심으로 모든 관련 파일이 어긋나지 않게 한 번에 업데이트한다.

## 1. 변경 사실 확인
사용자가 알려준 내용에서 아래를 명확히 확인한다 (누락된 핵심만 1~3개 짧게 질문):
- 기간 (YYYY.MM – YYYY.MM)
- 본인 역할 vs 팀 기여 경계
- 검증 가능한 정량 성과 (없으면 정성 결과로 두고 수치를 지어내지 않음)
- 기밀 / 익명화 필요 여부 (고객사명, 사내 프로젝트명 등)
- 기본 이력서(`resume/base/`)에도 바로 반영할지, 아니면 `bullet_bank.md` 후보로만 둘지

## 2. 일관성 있는 업데이트 순서
1. **`profile/master_profile.md`**: 사실과 출처(예: `[본인 확인 YYYY-MM-DD]`) 기록. 주의사항이 있으면 하단 `⚠️` 섹션에 추가.
2. **`profile/story_bank.md`**: 자소서·면접에서 쓸 만한 경험이면 STAR 에피소드 추가/갱신 및 문항 유형 매핑 표 반영.
3. **`profile/bullet_bank.md`**: 직무 각도 태그별 영문 bullet 후보 추가 (강한 동사, 1~2줄).
4. **`profile/form_defaults.md`**: 국내 지원 폼에 영향이 있으면(새 회사 500자 요약, 새 수상, 어학 갱신 등) 함께 반영.
5. **`profile/fit_rubric.md`**: 연차, 어학, 공통 강점/약점에 변화가 있으면 업데이트.
6. **`profile/cv-facts.json`**: 새 익명화/금지 표현이 생겼으면 `warn_phrases` 또는 `forbidden_phrases`에 추가.
7. **`resume/base/` & `profile/resume_map.md`** *(사용자가 기본 이력서 반영을 원할 때)*:
   - 해당 `.tex` 파일 수정 + `profile/resume_map.md` 갱신.
   - 로컬 LaTeX 엔진이 있으면 `scripts/build_resume.sh resume/base/resume.tex resume/out`으로 빌드해 페이지 수와 줄 넘침을 검증한다.

## 3. 보고
- 수정된 파일 목록과 핵심 변경점 요약을 간결히 보고한다.
- Overleaf를 함께 쓰고 있다면 Overleaf에도 반영해야 할 `.tex` 변경분을 함께 안내한다.
